import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/quiz.dart';
import '../../models/subject.dart';
import '../../models/topic.dart';
import '../../providers/content_providers.dart';
import '../../theme/app_colors.dart';
import '../quiz/quiz_screen.dart';
import 'question_list_screen.dart';

class TopicListScreen extends ConsumerWidget {
  final Subject subject;

  const TopicListScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicsAsync = ref.watch(topicsProvider(subject.serverId));
    final quizzesAsync = ref.watch(quizzesProvider(subject.serverId));

    return Scaffold(
      appBar: AppBar(title: Text(subject.name)),
      body: topicsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (topics) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              quizzesAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (quizzes) => _QuizzesSection(quizzes: quizzes),
              ),
              Text(
                'Topics',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              if (topics.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No topics available for this subject yet.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              for (final topic in topics) _TopicTile(topic: topic),
            ],
          );
        },
      ),
    );
  }
}

class _QuizzesSection extends StatelessWidget {
  final List<Quiz> quizzes;

  const _QuizzesSection({required this.quizzes});

  @override
  Widget build(BuildContext context) {
    if (quizzes.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quizzes',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          for (final quiz in quizzes)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(
                  Icons.quiz_outlined,
                  color: AppColors.gold,
                ),
                title: Text(quiz.title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => QuizScreen(quiz: quiz)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  final Topic topic;

  const _TopicTile({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(
          Icons.bookmark_border,
          color: AppColors.primaryBlue,
        ),
        title: Text(topic.name),
        subtitle: topic.description != null && topic.description!.isNotEmpty
            ? Text(
                topic.description!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => QuestionListScreen(topic: topic)),
        ),
      ),
    );
  }
}
