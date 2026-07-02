import 'dart:async';

import 'package:isar/isar.dart';

import '../models/attempt.dart';
import '../models/past_paper.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/quiz_question.dart';
import '../models/subject.dart';
import '../models/sync_meta.dart';
import '../models/topic.dart';
import 'api_client.dart';
import 'connectivity_service.dart';

enum SyncStatus { offline, syncing, synced, error }

/// Drives the offline-first sync cycle:
///  1. Full pull on login (populates local DB from empty).
///  2. On every reconnect: push unsynced attempts, then pull deltas since
///     the last stored `server_timestamp`.
///
/// Content screens never call the network directly — they read Isar, and
/// this service is the only writer of curriculum content into Isar.
class SyncService {
  final Isar _isar;
  final ApiClient _apiClient;
  final ConnectivityService _connectivity;

  final _statusController = StreamController<SyncStatus>.broadcast();
  Stream<SyncStatus> get statusStream => _statusController.stream;

  StreamSubscription<bool>? _connectivitySub;
  bool _wasOnline = true;

  SyncService({
    required Isar isar,
    required ApiClient apiClient,
    required ConnectivityService connectivity,
  }) : _isar = isar,
       _apiClient = apiClient,
       _connectivity = connectivity;

  /// Starts watching connectivity and runs a sync cycle on every
  /// offline -> online transition. Does not block UI interaction.
  Future<void> start() async {
    _wasOnline = await _connectivity.isOnline;
    _connectivitySub = _connectivity.onStatusChange.listen((isOnline) {
      if (isOnline && !_wasOnline) {
        syncCycle();
      } else if (!isOnline) {
        _statusController.add(SyncStatus.offline);
      }
      _wasOnline = isOnline;
    });
    if (_wasOnline) {
      await syncCycle();
    } else {
      _statusController.add(SyncStatus.offline);
    }
  }

  /// Stops watching connectivity (called on logout) without tearing down
  /// the status stream, since the same SyncService instance is reused for
  /// the next login.
  Future<void> stop() async {
    await _connectivitySub?.cancel();
    _connectivitySub = null;
  }

  void dispose() {
    _connectivitySub?.cancel();
    _statusController.close();
  }

  /// Full download with no `last_sync` — used right after login to seed an
  /// empty local database.
  Future<void> initialFullSync() async {
    _statusController.add(SyncStatus.syncing);
    try {
      final result = await _apiClient.syncPull();
      await _applyDeltas(result['deltas'] as Map<String, dynamic>? ?? {});
      await _storeTimestamp(result['server_timestamp'] as String?);
      _statusController.add(SyncStatus.synced);
    } catch (_) {
      _statusController.add(SyncStatus.error);
      rethrow;
    }
  }

  /// Push-then-pull cycle run on reconnect. Push and pull failures are
  /// handled independently: a dropped connection mid-push must never
  /// discard unsynced attempts, and must not block picking up new content.
  Future<void> syncCycle() async {
    _statusController.add(SyncStatus.syncing);
    var hadError = false;

    try {
      await _pushUnsyncedAttempts();
    } catch (_) {
      hadError = true;
    }

    try {
      final lastSync = await _readTimestamp();
      final result = await _apiClient.syncPull(lastSync: lastSync);
      await _applyDeltas(result['deltas'] as Map<String, dynamic>? ?? {});
      await _storeTimestamp(result['server_timestamp'] as String?);
    } catch (_) {
      hadError = true;
    }

    _statusController.add(hadError ? SyncStatus.error : SyncStatus.synced);
  }

  Future<void> _pushUnsyncedAttempts() async {
    final unsynced = await _isar.attempts
        .filter()
        .isSyncedEqualTo(false)
        .findAll();
    if (unsynced.isEmpty) return;

    // Failure here (e.g. connection drops mid-request) throws and leaves
    // every attempt's isSynced flag untouched — they are retried verbatim
    // on the next reconnect because clientId makes the push idempotent.
    await _apiClient.syncPush(unsynced.map((a) => a.toPushJson()).toList());

    await _isar.writeTxn(() async {
      for (final attempt in unsynced) {
        attempt.isSynced = true;
      }
      await _isar.attempts.putAll(unsynced);
    });
  }

  Future<void> _applyDeltas(Map<String, dynamic> deltas) async {
    final subjects = (deltas['subjects'] as List? ?? [])
        .map((e) => Subject.fromJson(e as Map<String, dynamic>))
        .toList();
    final topics = (deltas['topics'] as List? ?? [])
        .map((e) => Topic.fromJson(e as Map<String, dynamic>))
        .toList();
    final pastPapers = (deltas['past_papers'] as List? ?? [])
        .map((e) => PastPaper.fromJson(e as Map<String, dynamic>))
        .toList();
    final questions = (deltas['questions'] as List? ?? [])
        .map((e) => Question.fromJson(e as Map<String, dynamic>))
        .toList();
    final quizzes = (deltas['quizzes'] as List? ?? [])
        .map((e) => Quiz.fromJson(e as Map<String, dynamic>))
        .toList();
    final quizQuestions = (deltas['quiz_questions'] as List? ?? [])
        .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
        .toList();

    await _isar.writeTxn(() async {
      await _isar.subjects.putAll(subjects);
      await _isar.topics.putAll(topics);
      await _isar.pastPapers.putAll(pastPapers);
      await _isar.questions.putAll(questions);
      await _isar.quizs.putAll(quizzes);
      await _isar.quizQuestions.putAll(quizQuestions);
    });
  }

  Future<String?> _readTimestamp() async {
    final meta = await _isar.syncMetas.get(0);
    return meta?.lastSyncTimestamp;
  }

  Future<void> _storeTimestamp(String? timestamp) async {
    if (timestamp == null) return;
    await _isar.writeTxn(() async {
      await _isar.syncMetas.put(SyncMeta()..lastSyncTimestamp = timestamp);
    });
  }
}
