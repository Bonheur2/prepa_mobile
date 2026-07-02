import 'package:isar/isar.dart';

import '../models/attempt.dart';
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
}
