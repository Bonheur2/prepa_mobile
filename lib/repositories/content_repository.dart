import 'package:isar/isar.dart';

import '../models/attempt.dart';
import '../models/bookmark.dart';
import '../models/past_paper.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/quiz_question.dart';
import '../models/subject.dart';
import '../models/topic.dart';

class ContinueActivity {
  final Subject subject;
  final Topic topic;

  const ContinueActivity(this.subject, this.topic);
}

class LastPractice {
  final Subject subject;
  final Topic topic;
  final DateTime attemptedAt;
  final bool wasCorrect;

  const LastPractice({
    required this.subject,
    required this.topic,
    required this.attemptedAt,
    required this.wasCorrect,
  });
}

class SubjectMastery {
  final Subject subject;
  final int attempted;
  final int correct;

  const SubjectMastery({
    required this.subject,
    required this.attempted,
    required this.correct,
  });

  double get accuracy => attempted == 0 ? 0 : correct / attempted;
}

class ProgressSummary {
  final int totalAttempts;
  final int totalCorrect;
  final int totalQuizzes;
  final LastPractice? lastPractice;
  final List<SubjectMastery> bySubject;

  const ProgressSummary({
    required this.totalAttempts,
    required this.totalCorrect,
    required this.totalQuizzes,
    required this.lastPractice,
    required this.bySubject,
  });

  double get accuracy => totalAttempts == 0 ? 0 : totalCorrect / totalAttempts;
}

class _SubjectTally {
  final Subject subject;
  int attempted = 0;
  int correct = 0;

  _SubjectTally(this.subject);
}

class BookmarkedQuestion {
  final Question question;
  final String? topicName;
  final String? subjectName;

  const BookmarkedQuestion({
    required this.question,
    this.topicName,
    this.subjectName,
  });
}

class PracticeStreak {
  final int currentStreak;

  /// Date-only (time truncated), one entry per calendar day the student
  /// answered at least one question — powers the Home calendar's marked
  /// days.
  final Set<DateTime> practicedDates;

  const PracticeStreak({
    required this.currentStreak,
    required this.practicedDates,
  });
}

/// Every read here comes from Isar, never the network — curriculum browsing
/// must work with zero connectivity. `SyncService` is the only writer.
class ContentRepository {
  final Isar _isar;

  ContentRepository(this._isar);

  Stream<List<Subject>> watchSubjects() {
    return _isar.subjects
        .where()
        .watch(fireImmediately: true)
        .map((list) => list..sort((a, b) => a.name.compareTo(b.name)));
  }

  Stream<List<Topic>> watchTopics(String subjectServerId) {
    return _isar.topics
        .filter()
        .subjectServerIdEqualTo(subjectServerId)
        .watch(fireImmediately: true)
        .map((list) => list..sort((a, b) => a.order.compareTo(b.order)));
  }

  Stream<List<Question>> watchQuestions(String topicServerId) {
    return _isar.questions
        .filter()
        .topicServerIdEqualTo(topicServerId)
        .watch(fireImmediately: true);
  }

  Stream<List<Quiz>> watchQuizzes({String? subjectServerId}) {
    final query = subjectServerId != null
        ? _isar.quizs.filter().subjectServerIdEqualTo(subjectServerId)
        : _isar.quizs.filter().subjectServerIdIsNotNull();
    return query.watch(fireImmediately: true);
  }

  Stream<List<PastPaper>> watchPastPapers(String subjectServerId) {
    return _isar.pastPapers
        .filter()
        .subjectServerIdEqualTo(subjectServerId)
        .watch(fireImmediately: true)
        .map(
          (list) => list..sort((a, b) => (b.year ?? 0).compareTo(a.year ?? 0)),
        );
  }

  /// All questions across a subject's topics, for Exam Simulation — a
  /// `PastPaper` in this schema is just a title/year/file_url reference (no
  /// question linkage from the backend), so a timed mock exam draws from
  /// the subject's whole question bank rather than one specific paper.
  Future<List<Question>> questionsForSubject(String subjectServerId) async {
    final topics = await _isar.topics
        .filter()
        .subjectServerIdEqualTo(subjectServerId)
        .findAll();
    final topicIds = topics.map((t) => t.serverId).toSet();
    if (topicIds.isEmpty) return [];
    return _isar.questions
        .filter()
        .anyOf(topicIds, (q, id) => q.topicServerIdEqualTo(id))
        .findAll();
  }

  /// Resolves a quiz's ordered question list by joining `QuizQuestion` ->
  /// `Question` locally, mirroring what the server would return.
  Future<List<Question>> questionsForQuiz(String quizServerId) async {
    final links = await _isar.quizQuestions
        .filter()
        .quizServerIdEqualTo(quizServerId)
        .findAll();
    links.sort((a, b) => a.order.compareTo(b.order));

    final questions = <Question>[];
    for (final link in links) {
      final question = await _isar.questions
          .filter()
          .serverIdEqualTo(link.questionServerId)
          .findFirst();
      if (question != null) questions.add(question);
    }
    return questions;
  }

  Future<Subject?> subjectByServerId(String serverId) {
    return _isar.subjects.filter().serverIdEqualTo(serverId).findFirst();
  }

  /// Powers the "Continue where you left off" card on Home: resolves the
  /// subject/topic of the most recent local attempt, synced or not.
  Future<ContinueActivity?> latestActivity() async {
    final attempts = await _isar.attempts
        .where()
        .sortByAttemptedAtDesc()
        .limit(1)
        .findAll();
    if (attempts.isEmpty) return null;

    final question = await _isar.questions
        .filter()
        .serverIdEqualTo(attempts.first.questionServerId)
        .findFirst();
    if (question == null) return null;

    final topic = await _isar.topics
        .filter()
        .serverIdEqualTo(question.topicServerId)
        .findFirst();
    if (topic == null) return null;

    final subject = await subjectByServerId(topic.subjectServerId);
    if (subject == null) return null;

    return ContinueActivity(subject, topic);
  }

  /// Powers the Profile screen's "Your Progress" section: overall
  /// accuracy, the most recent attempt (with its subject/topic and
  /// whether it was correct), and a per-subject accuracy breakdown.
  /// Everything is derived from locally-stored `Attempt`s, synced or not,
  /// so it works fully offline.
  Future<ProgressSummary> progressSummary() async {
    final attempts = await _isar.attempts
        .where()
        .sortByAttemptedAtDesc()
        .findAll();
    if (attempts.isEmpty) {
      return const ProgressSummary(
        totalAttempts: 0,
        totalCorrect: 0,
        totalQuizzes: 0,
        lastPractice: null,
        bySubject: [],
      );
    }

    final questionsByServerId = {
      for (final q in await _isar.questions.where().findAll()) q.serverId: q,
    };
    final topicsByServerId = {
      for (final t in await _isar.topics.where().findAll()) t.serverId: t,
    };
    final subjectsByServerId = {
      for (final s in await _isar.subjects.where().findAll()) s.serverId: s,
    };

    LastPractice? lastPractice;
    var totalCorrect = 0;
    final tallies = <String, _SubjectTally>{};
    final quizIds = <String>{};

    for (final attempt in attempts) {
      if (attempt.isCorrect) totalCorrect++;
      if (attempt.quizServerId != null) quizIds.add(attempt.quizServerId!);

      final question = questionsByServerId[attempt.questionServerId];
      final topic = question == null
          ? null
          : topicsByServerId[question.topicServerId];
      final subject = topic == null
          ? null
          : subjectsByServerId[topic.subjectServerId];
      if (topic == null || subject == null) continue;

      final tally = tallies.putIfAbsent(
        subject.serverId,
        () => _SubjectTally(subject),
      );
      tally.attempted++;
      if (attempt.isCorrect) tally.correct++;

      lastPractice ??= LastPractice(
        subject: subject,
        topic: topic,
        attemptedAt: attempt.attemptedAt,
        wasCorrect: attempt.isCorrect,
      );
    }

    return ProgressSummary(
      totalAttempts: attempts.length,
      totalCorrect: totalCorrect,
      totalQuizzes: quizIds.length,
      lastPractice: lastPractice,
      bySubject: [
        for (final tally in tallies.values)
          SubjectMastery(
            subject: tally.subject,
            attempted: tally.attempted,
            correct: tally.correct,
          ),
      ],
    );
  }

  /// Bookmarked questions with their topic/subject resolved, newest first.
  /// `Bookmark` itself only stores `questionServerId` (see `Bookmark`'s
  /// doc comment for why) — this is where that gets joined back into
  /// something a screen can render directly.
  Stream<List<BookmarkedQuestion>> watchBookmarkedQuestions() {
    return _isar.bookmarks.where().watch(fireImmediately: true).asyncMap((
      bookmarks,
    ) async {
      final sorted = List.of(bookmarks)
        ..sort((a, b) => b.bookmarkedAt.compareTo(a.bookmarkedAt));

      final topicsByServerId = {
        for (final t in await _isar.topics.where().findAll()) t.serverId: t,
      };
      final subjectsByServerId = {
        for (final s in await _isar.subjects.where().findAll()) s.serverId: s,
      };

      final result = <BookmarkedQuestion>[];
      for (final bookmark in sorted) {
        final question = await _isar.questions
            .filter()
            .serverIdEqualTo(bookmark.questionServerId)
            .findFirst();
        if (question == null) continue;

        final topic = topicsByServerId[question.topicServerId];
        final subject = topic == null
            ? null
            : subjectsByServerId[topic.subjectServerId];
        result.add(
          BookmarkedQuestion(
            question: question,
            topicName: topic?.name,
            subjectName: subject?.name,
          ),
        );
      }
      return result;
    });
  }

  /// Consecutive-day practice streak (any recorded `Attempt` counts,
  /// regardless of source) plus the full set of practiced dates so the
  /// Home calendar can mark every day, not just the current streak.
  Future<PracticeStreak> practiceStreak() async {
    final attempts = await _isar.attempts.where().findAll();
    final dates = <DateTime>{
      for (final a in attempts)
        DateTime(a.attemptedAt.year, a.attemptedAt.month, a.attemptedAt.day),
    };

    var today = DateTime.now();
    today = DateTime(today.year, today.month, today.day);
    // If today has no practice yet, count from yesterday instead so an
    // in-progress streak doesn't read as already broken partway through
    // the day.
    var cursor = dates.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));

    var streak = 0;
    while (dates.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return PracticeStreak(currentStreak: streak, practicedDates: dates);
  }
}
