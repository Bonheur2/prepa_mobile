import 'package:flutter/material.dart';

import '../../models/question.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gold_cta_button.dart';

class ExamReviewItem {
  final Question question;
  final String? studentAnswer;
  final bool isCorrect;

  const ExamReviewItem({
    required this.question,
    required this.studentAnswer,
    required this.isCorrect,
  });
}

/// Shown only after the exam is submitted — this is where correctness is
/// revealed for the first time, mirroring how a real exam is graded after
/// the fact rather than question-by-question.
class ExamResultScreen extends StatelessWidget {
  final String subjectName;
  final int correct;
  final int total;
  final List<ExamReviewItem> reviews;
  final bool autoSubmitted;

  const ExamResultScreen({
    super.key,
    required this.subjectName,
    required this.correct,
    required this.total,
    required this.reviews,
    required this.autoSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : ((correct / total) * 100).round();
    final passed = total > 0 && correct / total >= 0.5;

    return Scaffold(
      appBar: AppBar(title: Text('$subjectName Exam Results')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (autoSubmitted)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.15),
                borderRadius: BorderRadius.zero,
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.timer_off_outlined,
                    size: 16,
                    color: AppColors.warning,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Time's up — the exam was submitted automatically.",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Center(
            child: Column(
              children: [
                Icon(
                  passed ? Icons.emoji_events_outlined : Icons.replay_outlined,
                  size: 64,
                  color: passed ? AppColors.gold : AppColors.textSecondary,
                ),
                const SizedBox(height: 12),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$correct out of $total correct',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Answer Review',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          const SizedBox(height: 12),
          for (final (index, review) in reviews.indexed)
            _ReviewTile(index: index, review: review),
          const SizedBox(height: 20),
          GoldCtaButton(
            label: 'Back to Subjects',
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final int index;
  final ExamReviewItem review;

  const _ReviewTile({required this.index, required this.review});

  @override
  Widget build(BuildContext context) {
    final question = review.question;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: Icon(
          review.isCorrect ? Icons.check_circle : Icons.cancel,
          color: review.isCorrect ? AppColors.success : AppColors.error,
        ),
        title: Text('${index + 1}. ${question.text}'),
        subtitle: Text(
          review.studentAnswer == null
              ? 'Not answered'
              : 'Your answer: ${review.studentAnswer}',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Correct answer: ${question.correctAnswer}',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.success,
            ),
          ),
          if (question.explanation != null &&
              question.explanation!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              question.explanation!,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
