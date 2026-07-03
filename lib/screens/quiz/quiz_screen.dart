import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/question.dart';
import '../../models/quiz.dart';
import '../../providers/content_providers.dart';
import '../../providers/core_providers.dart';
import '../../theme/app_colors.dart';
import '../../widgets/bookmark_button.dart';
import 'quiz_result_screen.dart';

/// One question at a time, immediate correct/incorrect feedback, gold
/// progress bar. Every answer is written to Isar immediately via
/// AttemptRepository — quiz taking works fully offline, sync happens later.
///
/// Three ways to start a quiz:
///  - [QuizScreen.new]: a pre-built quiz, questions resolved from Isar via
///    `quizQuestionsProvider` (join of QuizQuestion -> Question).
///  - [QuizScreen.withQuestions]: a pre-built quiz whose questions the
///    caller already has in hand (e.g. adaptive practice), skipping the
///    redundant re-fetch.
///  - [QuizScreen.practice]: an ad-hoc, unsaved practice session — no
///    server-side quiz backs it, so `quizServerId` is left null (the sync
///    contract already treats `quiz_id` as optional per attempt).
///
/// Regardless of source, the question order is shuffled once per attempt
/// (cached in State, not recomputed on rebuild) so retaking the same quiz
/// doesn't present questions in the same memorized order.
class QuizScreen extends ConsumerStatefulWidget {
  final String title;
  final String? quizServerId;
  final List<Question>? preloadedQuestions;

  QuizScreen({super.key, required Quiz quiz})
    : title = quiz.title,
      quizServerId = quiz.serverId,
      preloadedQuestions = null;

  QuizScreen.withQuestions({
    super.key,
    required Quiz quiz,
    required List<Question> questions,
  }) : title = quiz.title,
       quizServerId = quiz.serverId,
       preloadedQuestions = questions;

  const QuizScreen.practice({
    super.key,
    required this.title,
    required List<Question> questions,
  }) : quizServerId = null,
       preloadedQuestions = questions;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _index = 0;
  int _correctCount = 0;
  String? _selectedAnswer;
  bool _answered = false;
  DateTime _questionStartedAt = DateTime.now();

  List<Question>? _shuffled;

  List<Question> _shuffle(List<Question> source) {
    return _shuffled ??= (List.of(source)..shuffle());
  }

  void _selectAnswer(Question question, String answer) {
    if (_answered) return;
    final isCorrect = answer == question.correctAnswer;
    final timeSpent = DateTime.now().difference(_questionStartedAt).inSeconds;

    setState(() {
      _selectedAnswer = answer;
      _answered = true;
      if (isCorrect) _correctCount++;
    });

    ref
        .read(attemptRepositoryProvider)
        .recordAttempt(
          questionServerId: question.serverId,
          quizServerId: widget.quizServerId,
          studentAnswer: answer,
          isCorrect: isCorrect,
          timeSpentSeconds: timeSpent,
        );
    // Home's "Continue where you left off"/streak calendar and Profile's
    // "Your Progress" all stay mounted (IndexedStack), so they won't pick
    // up this new attempt on their own — refresh them explicitly.
    ref.invalidate(continueActivityProvider);
    ref.invalidate(progressSummaryProvider);
    ref.invalidate(practiceStreakProvider);
  }

  void _next(int total) {
    if (_index + 1 >= total) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(
            quizTitle: widget.title,
            correct: _correctCount,
            total: total,
          ),
        ),
      );
      return;
    }
    setState(() {
      _index++;
      _selectedAnswer = null;
      _answered = false;
      _questionStartedAt = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.preloadedQuestions != null) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          final leave = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Leave quiz?'),
              content: const Text('Your progress on this attempt will be lost.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Stay'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Leave'),
                ),
              ],
            ),
          );
          if (leave == true && context.mounted) Navigator.of(context).pop();
        },
        child: Scaffold(
          appBar: AppBar(title: Text(widget.title)),
          body: _QuizBody(
            questions: _shuffle(widget.preloadedQuestions!),
            index: _index,
            selectedAnswer: _selectedAnswer,
            answered: _answered,
            onSelect: _selectAnswer,
            onNext: _next,
          ),
        ),
      );
    }

    final questionsAsync = ref.watch(
      quizQuestionsProvider(widget.quizServerId!),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Leave quiz?'),
            content: const Text('Your progress on this attempt will be lost.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Stay'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Leave'),
              ),
            ],
          ),
        );
        if (leave == true && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: questionsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Error: $error')),
          data: (questions) => _QuizBody(
            questions: _shuffle(questions),
            index: _index,
            selectedAnswer: _selectedAnswer,
            answered: _answered,
            onSelect: _selectAnswer,
            onNext: _next,
          ),
        ),
      ),
    );
  }
}

class _QuizBody extends StatelessWidget {
  final List<Question> questions;
  final int index;
  final String? selectedAnswer;
  final bool answered;
  final void Function(Question question, String answer) onSelect;
  final void Function(int total) onNext;

  const _QuizBody({
    required this.questions,
    required this.index,
    required this.selectedAnswer,
    required this.answered,
    required this.onSelect,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Center(
        child: Text(
          'This quiz has no questions yet.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }
    final question = questions[index];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.zero,
            child: LinearProgressIndicator(
              value: (index + (answered ? 1 : 0)) / questions.length,
              minHeight: 8,
              backgroundColor: AppColors.border,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${index + 1} of ${questions.length}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              BookmarkButton(questionServerId: question.serverId),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            question.text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                for (final option in question.options)
                  _OptionTile(
                    option: option,
                    question: question,
                    selectedAnswer: selectedAnswer,
                    answered: answered,
                    onTap: () => onSelect(question, option),
                  ),
              ],
            ),
          ),
          if (answered)
            ElevatedButton(
              onPressed: () => onNext(questions.length),
              child: Text(
                index + 1 >= questions.length ? 'See Results' : 'Next Question',
              ),
            ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String option;
  final Question question;
  final String? selectedAnswer;
  final bool answered;
  final VoidCallback onTap;

  const _OptionTile({
    required this.option,
    required this.question,
    required this.selectedAnswer,
    required this.answered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppColors.border;
    Color? backgroundColor;
    IconData? trailingIcon;
    Color? trailingColor;

    if (answered) {
      final isCorrectOption = option == question.correctAnswer;
      final isSelected = option == selectedAnswer;
      if (isCorrectOption) {
        borderColor = AppColors.success;
        backgroundColor = AppColors.success.withValues(alpha: 0.08);
        trailingIcon = Icons.check_circle;
        trailingColor = AppColors.success;
      } else if (isSelected) {
        borderColor = AppColors.error;
        backgroundColor = AppColors.error.withValues(alpha: 0.08);
        trailingIcon = Icons.cancel;
        trailingColor = AppColors.error;
      }
    } else if (option == selectedAnswer) {
      borderColor = AppColors.primaryBlue;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.zero,
        onTap: answered ? null : onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.surface,
            border: Border.all(
              color: borderColor,
              width: borderColor == AppColors.border ? 1 : 2,
            ),
            borderRadius: BorderRadius.zero,
          ),
          child: Row(
            children: [
              Expanded(child: Text(option)),
              if (trailingIcon != null)
                Icon(trailingIcon, color: trailingColor, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
