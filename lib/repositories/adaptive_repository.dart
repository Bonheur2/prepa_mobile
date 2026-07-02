import 'package:isar/isar.dart';

import '../models/question.dart';
import '../models/quiz.dart';
import '../services/api_client.dart';

class AdaptiveQuizResult {
  final Quiz quiz;
  final List<Question> questions;

  const AdaptiveQuizResult(this.quiz, this.questions);
}

/// Requesting an adaptive quiz requires connectivity (the server picks
/// questions from the student's mastery gaps), but the resulting quiz and
/// questions are cached into Isar so the quiz itself can still be taken,
/// resumed, or reviewed offline afterward.
class AdaptiveRepository {
  final ApiClient _apiClient;
  final Isar _isar;

  AdaptiveRepository({required ApiClient apiClient, required Isar isar})
    : _apiClient = apiClient,
      _isar = isar;

  Future<AdaptiveQuizResult> requestAdaptiveQuiz({
    String? subjectId,
    int? questionCount,
  }) async {
    final result = await _apiClient.adaptiveQuiz(
      subjectId: subjectId,
      questionCount: questionCount,
    );

    final quiz = Quiz.fromJson(result['quiz'] as Map<String, dynamic>);
    final questions = (result['questions'] as List)
        .map((e) => Question.fromJson(e as Map<String, dynamic>))
        .toList();

    await _isar.writeTxn(() async {
      await _isar.quizs.put(quiz);
      await _isar.questions.putAll(questions);
    });

    return AdaptiveQuizResult(quiz, questions);
  }
}
