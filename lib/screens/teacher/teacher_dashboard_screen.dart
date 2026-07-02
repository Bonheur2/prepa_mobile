import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';
import '../../providers/dashboard_providers.dart';
import '../../theme/app_colors.dart';
import 'student_detail_screen.dart';
import 'weak_topics_report_screen.dart';

double _masteryOf(Map<String, dynamic> student) {
  final value =
      student['mastery'] ?? student['average_score'] ?? student['score'];
  if (value is num) return value.toDouble();
  return 0;
}

/// Teacher/admin only — gated by role at the router in main.dart, never
/// shown to students.
class TeacherDashboardScreen extends ConsumerWidget {
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).valueOrNull;
    final studentsAsync = ref.watch(dashboardStudentsProvider(user?.level));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const WeakTopicsReportScreen(),
                ),
              ),
              icon: const Icon(Icons.insights_outlined),
              label: const Text('Class-wide Weak Topics Report'),
            ),
          ),
          Expanded(
            child: studentsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
              data: (students) {
                if (students.isEmpty) {
                  return const Center(
                    child: Text(
                      'No students found.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  );
                }
                final sorted = List<Map<String, dynamic>>.from(
                  students.cast<Map<String, dynamic>>(),
                )..sort((a, b) => _masteryOf(a).compareTo(_masteryOf(b)));

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: sorted.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final student = sorted[index];
                    final mastery = _masteryOf(student);
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primaryBlueLight
                              .withValues(alpha: 0.2),
                          child: Text(
                            '${(mastery * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ),
                        title: Text(student['name']?.toString() ?? 'Student'),
                        subtitle: Text(
                          student['level']?.toString() ??
                              student['school_name']?.toString() ??
                              '',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => StudentDetailScreen(
                              studentId: student['id'].toString(),
                              studentName:
                                  student['name']?.toString() ?? 'Student',
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
