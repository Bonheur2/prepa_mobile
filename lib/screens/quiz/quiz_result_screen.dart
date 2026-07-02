import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gold_cta_button.dart';

class QuizResultScreen extends StatelessWidget {
  final String quizTitle;
  final int correct;
  final int total;

  const QuizResultScreen({
    super.key,
    required this.quizTitle,
    required this.correct,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : ((correct / total) * 100).round();
    final passed = total > 0 && correct / total >= 0.5;

    return Scaffold(
      appBar: AppBar(title: Text(quizTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                passed ? Icons.emoji_events_outlined : Icons.replay_outlined,
                size: 72,
                color: passed ? AppColors.gold : AppColors.textSecondary,
              ),
              const SizedBox(height: 16),
              Text(
                '$percent%',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$correct out of $total correct',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),
              GoldCtaButton(
                label: 'Back to Subjects',
                onPressed: () =>
                    Navigator.of(context).popUntil((route) => route.isFirst),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
