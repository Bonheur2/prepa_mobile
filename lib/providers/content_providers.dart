import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/past_paper.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/subject.dart';
import '../models/topic.dart';
import '../repositories/content_repository.dart';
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

final pastPapersProvider = StreamProvider.family<List<PastPaper>, String>((
  ref,
  subjectServerId,
) {
  return ref.watch(contentRepositoryProvider).watchPastPapers(subjectServerId);
});

/// The full question pool for Exam Simulation — see
/// `ContentRepository.questionsForSubject` for why this isn't scoped to one
/// specific past paper.
final subjectQuestionsProvider = FutureProvider.family<List<Question>, String>((
  ref,
  subjectServerId,
) {
  return ref
      .watch(contentRepositoryProvider)
      .questionsForSubject(subjectServerId);
});

final continueActivityProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(contentRepositoryProvider).latestActivity();
});

/// Powers the Profile screen's "Your Progress" section. Not auto-refreshing
/// while mounted (Profile stays alive in StudentShell's IndexedStack) —
/// `QuizScreen` explicitly invalidates this after every recorded attempt,
/// matching the same manual-invalidation pattern `continueActivityProvider`
/// already uses via pull-to-refresh on Home.
final progressSummaryProvider = FutureProvider.autoDispose<ProgressSummary>((
  ref,
) {
  return ref.watch(contentRepositoryProvider).progressSummary();
});

/// Powers the streak calendar on Home. Same manual-invalidation pattern as
/// `progressSummaryProvider` — see that provider's doc comment.
final practiceStreakProvider = FutureProvider.autoDispose<PracticeStreak>((
  ref,
) {
  return ref.watch(contentRepositoryProvider).practiceStreak();
});

final bookmarkedQuestionsProvider = StreamProvider<List<BookmarkedQuestion>>((
  ref,
) {
  return ref.watch(contentRepositoryProvider).watchBookmarkedQuestions();
});

final isBookmarkedProvider = StreamProvider.family<bool, String>((
  ref,
  questionServerId,
) {
  return ref
      .watch(bookmarkRepositoryProvider)
      .watchIsBookmarked(questionServerId);
});
