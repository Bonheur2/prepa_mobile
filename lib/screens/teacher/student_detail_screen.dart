import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/dashboard_providers.dart';
import '../../theme/app_colors.dart';

class StudentDetailScreen extends ConsumerWidget {
  final String studentId;
  final String studentName;

  const StudentDetailScreen({
    super.key,
    required this.studentId,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(dashboardStudentDetailProvider(studentId));

    return Scaffold(
      appBar: AppBar(title: Text(studentName)),
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (detail) {
          final gaps =
              (detail['weak_topics'] ?? detail['gaps'] ?? []) as List<dynamic>;
          final quizzesTaken =
              detail['quizzes_taken'] ?? detail['attempts_count'];
          final overallMastery = detail['mastery'] ?? detail['average_score'];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatColumn(
                        label: 'Mastery',
                        value: overallMastery is num
                            ? '${(overallMastery * 100).round()}%'
                            : '—',
                      ),
                      _StatColumn(
                        label: 'Quizzes taken',
                        value: quizzesTaken?.toString() ?? '—',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Weak Topics',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              if (gaps.isEmpty)
                const Text(
                  'No weak topics identified.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              for (final gap in gaps)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(
                      Icons.trending_down,
                      color: AppColors.error,
                    ),
                    title: Text(
                      gap is Map
                          ? (gap['topic_name']?.toString() ??
                                gap['name']?.toString() ??
                                'Topic')
                          : gap.toString(),
                    ),
                    subtitle: gap is Map && gap['mastery'] != null
                        ? Text(
                            'Mastery: ${((gap['mastery'] as num) * 100).round()}%',
                          )
                        : null,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;

  const _StatColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
