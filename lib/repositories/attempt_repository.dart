import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../models/attempt.dart';

const _uuid = Uuid();

/// Writes quiz attempts to Isar immediately and unconditionally. Network
/// state is irrelevant here: SyncService picks up anything with
/// `isSynced == false` on the next reconnect.
class AttemptRepository {
  final Isar _isar;

  AttemptRepository(this._isar);

  Future<Attempt> recordAttempt({
    required String questionServerId,
    String? quizServerId,
    required String studentAnswer,
    required bool isCorrect,
    int? timeSpentSeconds,
  }) async {
    final attempt = Attempt()
      ..clientId = _uuid.v4()
      ..questionServerId = questionServerId
      ..quizServerId = quizServerId
      ..studentAnswer = studentAnswer
      ..isCorrect = isCorrect
      ..timeSpentSeconds = timeSpentSeconds
      ..attemptedAt = DateTime.now()
      ..isSynced = false;

    await _isar.writeTxn(() => _isar.attempts.put(attempt));
    return attempt;
  }

  Stream<int> watchUnsyncedCount() {
    return _isar.attempts
        .filter()
        .isSyncedEqualTo(false)
        .watch(fireImmediately: true)
        .map((list) => list.length);
  }
}
