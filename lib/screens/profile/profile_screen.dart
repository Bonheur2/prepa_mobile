import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/content_providers.dart';
import '../../repositories/content_repository.dart';
import '../../theme/app_colors.dart';
import '../../widgets/sync_status_indicator.dart';
import 'bookmarked_questions_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).valueOrNull;
    final isDemo = ref.watch(isDemoSessionProvider).valueOrNull ?? false;
    final progressAsync = ref.watch(progressSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: user == null
          ? const SizedBox.shrink()
          : RefreshIndicator(
              onRefresh: () async => ref.invalidate(progressSummaryProvider),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.primaryBlue,
                      child: Text(
                        user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.name,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  if (isDemo) ...[
                    const SizedBox(height: 10),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.zero,
                        ),
                        child: const Text(
                          'Demo Mode — sample content, no real backend',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.warning,
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 28),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Your Progress',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  progressAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, _) => Text(
                      'Error: $error',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    data: (progress) => _ProgressSection(progress: progress),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Column(
                      children: [
                        _InfoRow(
                          icon: Icons.school_outlined,
                          label: 'Level',
                          value: user.level ?? '—',
                        ),
                        const Divider(height: 1),
                        _InfoRow(
                          icon: Icons.apartment_outlined,
                          label: 'School',
                          value: user.schoolName ?? '—',
                        ),
                        const Divider(height: 1),
                        _InfoRow(
                          icon: Icons.badge_outlined,
                          label: 'Role',
                          value: switch (user.role) {
                            UserRole.student => 'Student',
                            UserRole.teacher => 'Teacher',
                            UserRole.admin => 'Admin',
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Sync status',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SyncStatusIndicator(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.bookmark_outline,
                        color: AppColors.gold,
                      ),
                      title: const Text('Bookmarked Questions'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const BookmarkedQuestionsScreen(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: () => ref.read(authProvider.notifier).logout(),
                    icon: const Icon(Icons.logout, color: AppColors.error),
                    label: const Text(
                      'Log out',
                      style: TextStyle(color: AppColors.error),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _ProgressSection extends StatelessWidget {
  final ProgressSummary progress;

  const _ProgressSection({required this.progress});

  @override
  Widget build(BuildContext context) {
    if (progress.totalAttempts == 0) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "You haven't answered any questions yet. Start a quiz to "
            'see your progress here.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final sortedBySubject = List<SubjectMastery>.of(progress.bySubject)
      ..sort((a, b) => a.accuracy.compareTo(b.accuracy));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: 'Questions answered',
                value: '${progress.totalAttempts}',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatTile(
                label: 'Accuracy',
                value: '${(progress.accuracy * 100).round()}%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatTile(
                label: 'Quizzes taken',
                value: '${progress.totalQuizzes}',
              ),
            ),
          ],
        ),
        if (progress.lastPractice != null) ...[
          const SizedBox(height: 12),
          _LastPracticeCard(lastPractice: progress.lastPractice!),
        ],
        if (sortedBySubject.isNotEmpty) ...[
          const SizedBox(height: 20),
          const Text(
            'By subject',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          for (final mastery in sortedBySubject)
            _SubjectMasteryRow(mastery: mastery),
        ],
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryBlue,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LastPracticeCard extends StatelessWidget {
  final LastPractice lastPractice;

  const _LastPracticeCard({required this.lastPractice});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          lastPractice.wasCorrect ? Icons.check_circle : Icons.cancel,
          color: lastPractice.wasCorrect ? AppColors.success : AppColors.error,
        ),
        title: Text(
          '${lastPractice.subject.name} · ${lastPractice.topic.name}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(_relativeTime(lastPractice.attemptedAt)),
      ),
    );
  }

  static String _relativeTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'Last practice: just now';
    if (diff.inMinutes < 60) {
      return 'Last practice: ${diff.inMinutes}m ago';
    }
    if (diff.inHours < 24) return 'Last practice: ${diff.inHours}h ago';
    return 'Last practice: ${diff.inDays}d ago';
  }
}

class _SubjectMasteryRow extends StatelessWidget {
  final SubjectMastery mastery;

  const _SubjectMasteryRow({required this.mastery});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(mastery.subject.name),
              Text(
                '${(mastery.accuracy * 100).round()}% · ${mastery.attempted} answered',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.zero,
            child: LinearProgressIndicator(
              value: mastery.accuracy,
              minHeight: 6,
              backgroundColor: AppColors.border,
              color: mastery.accuracy < 0.5
                  ? AppColors.warning
                  : AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Text(value, style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
