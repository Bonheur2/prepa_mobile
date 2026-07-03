import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/question.dart';
import '../../models/topic.dart';
import '../../providers/content_providers.dart';
import '../../theme/app_colors.dart';
import '../../widgets/bookmark_button.dart';
import '../../widgets/empty_state.dart';

/// Read-only question browser — lets a student review a topic's question
/// bank (with answers revealed on tap) without it counting as a quiz
/// attempt. Reads Isar directly, so it works fully offline.
class QuestionListScreen extends ConsumerWidget {
  final Topic topic;

  const QuestionListScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questionsAsync = ref.watch(questionsProvider(topic.serverId));

    return Scaffold(
      appBar: AppBar(title: Text(topic.name)),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (questions) {
          if (questions.isEmpty) {
            return const EmptyState(
              icon: Icons.quiz_outlined,
              message: 'No questions available for this topic yet.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: questions.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) =>
                _QuestionTile(question: questions[index], index: index),
          );
        },
      ),
    );
  }
}

class _QuestionTile extends StatelessWidget {
  final Question question;
  final int index;

  const _QuestionTile({required this.question, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text('${index + 1}. ${question.text}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            BookmarkButton(questionServerId: question.serverId),
            const Icon(Icons.expand_more, color: AppColors.textSecondary),
          ],
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final option in question.options)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    option == question.correctAnswer
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    size: 18,
                    color: option == question.correctAnswer
                        ? AppColors.success
                        : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      option,
                      style: TextStyle(
                        color: option == question.correctAnswer
                            ? AppColors.success
                            : AppColors.textPrimary,
                        fontWeight: option == question.correctAnswer
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (question.explanation != null &&
              question.explanation!.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 4),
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
