import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/question.dart';
import '../models/quiz.dart';
import '../models/subject.dart';
import '../models/topic.dart';
import 'core_providers.dart';

/// All content providers stream directly from Isar via ContentRepository —
/// they update live as SyncService writes new deltas, with no manual
/// refresh needed, and work identically online or offline.

final subjectsProvider = StreamProvider<List<Subject>>((ref) {
  return ref.watch(contentRepositoryProvider).watchSubjects();
});

final topicsProvider = StreamProvider.family<List<Topic>, String>((
  ref,
  subjectServerId,
) {
  return ref.watch(contentRepositoryProvider).watchTopics(subjectServerId);
});

final questionsProvider = StreamProvider.family<List<Question>, String>((
  ref,
  topicServerId,
) {
  return ref.watch(contentRepositoryProvider).watchQuestions(topicServerId);
});

final quizzesProvider = StreamProvider.family<List<Quiz>, String?>((
  ref,
  subjectServerId,
) {
  return ref
      .watch(contentRepositoryProvider)
      .watchQuizzes(subjectServerId: subjectServerId);
});

final quizQuestionsProvider = FutureProvider.family<List<Question>, String>((
  ref,
  quizServerId,
) {
  return ref.watch(contentRepositoryProvider).questionsForQuiz(quizServerId);
});

final continueActivityProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(contentRepositoryProvider).latestActivity();
});
