import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/question.dart';
import '../../models/quiz.dart';
import '../../providers/content_providers.dart';
import '../../providers/core_providers.dart';
import '../../theme/app_colors.dart';
import 'quiz_result_screen.dart';

/// One question at a time, immediate correct/incorrect feedback, gold
/// progress bar. Every answer is written to Isar immediately via
/// AttemptRepository — quiz taking works fully offline, sync happens later.
class QuizScreen extends ConsumerStatefulWidget {
  final Quiz quiz;

  const QuizScreen({super.key, required this.quiz});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _index = 0;
  int _correctCount = 0;
  String? _selectedAnswer;
  bool _answered = false;
  DateTime _questionStartedAt = DateTime.now();

  void _selectAnswer(Question question, String answer) {
    if (_answered) return;
    final isCorrect = answer == question.correctAnswer;
    final timeSpent = DateTime.now()
        .difference(_questionStartedAt)
        .inSeconds;

    setState(() {
      _selectedAnswer = answer;
      _answered = true;
      if (isCorrect) _correctCount++;
    });

    ref
        .read(attemptRepositoryProvider)
        .recordAttempt(
          questionServerId: question.serverId,
          quizServerId: widget.quiz.serverId,
          studentAnswer: answer,
          isCorrect: isCorrect,
          timeSpentSeconds: timeSpent,
        );
  }

  void _next(int total) {
    if (_index + 1 >= total) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(
            quizTitle: widget.quiz.title,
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
    final questionsAsync = ref.watch(quizQuestionsProvider(widget.quiz.serverId));

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (questions) {
          if (questions.isEmpty) {
            return const Center(
              child: Text(
                'This quiz has no questions yet.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }
          final question = questions[_index];
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (_index + (_answered ? 1 : 0)) / questions.length,
                    minHeight: 8,
                    backgroundColor: AppColors.border,
                    color: AppColors.gold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Question ${_index + 1} of ${questions.length}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  question.text,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView(
                    children: [
                      for (final option in question.options)
                        _OptionTile(
                          option: option,
                          question: question,
                          selectedAnswer: _selectedAnswer,
                          answered: _answered,
                          onTap: () => _selectAnswer(question, option),
                        ),
                    ],
                  ),
                ),
                if (_answered)
                  ElevatedButton(
                    onPressed: () => _next(questions.length),
                    child: Text(
                      _index + 1 >= questions.length
                          ? 'See Results'
                          : 'Next Question',
                    ),
                  ),
              ],
            ),
          );
        },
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
        borderRadius: BorderRadius.circular(10),
        onTap: answered ? null : onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.surface,
            border: Border.all(color: borderColor, width: borderColor == AppColors.border ? 1 : 2),
            borderRadius: BorderRadius.circular(10),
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
