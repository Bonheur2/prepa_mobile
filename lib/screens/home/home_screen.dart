import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';
import '../../providers/content_providers.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gold_cta_button.dart';
import '../../widgets/streak_calendar_card.dart';
import '../../widgets/sync_status_indicator.dart';
import '../adaptive/adaptive_practice_screen.dart';
import '../subjects/subject_list_screen.dart';
import '../subjects/topic_list_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).valueOrNull;
    final subjectsAsync = ref.watch(subjectsProvider);
    final continueAsync = ref.watch(continueActivityProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', width: 28, height: 28),
            const SizedBox(width: 10),
            const Text('PREPA'),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(child: SyncStatusIndicator()),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(continueActivityProvider);
          ref.invalidate(practiceStreakProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Hi${user != null ? ', ${user.name.split(' ').first}' : ''}',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            if (user?.level != null) ...[
              const SizedBox(height: 4),
              Text(
                user!.level!,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 20),
            continueAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, _) => const SizedBox.shrink(),
              data: (activity) {
                if (activity == null) return const SizedBox.shrink();
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.zero,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            TopicListScreen(subject: activity.subject),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.history,
                            color: AppColors.primaryBlue,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Continue where you left off',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  '${activity.subject.name} · ${activity.topic.name}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subjects',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const SubjectListScreen(),
                    ),
                  ),
                  child: Text(
                    subjectsAsync.valueOrNull != null
                        ? 'See all (${subjectsAsync.valueOrNull!.length})'
                        : 'See all',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            subjectsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Text('Error: $error'),
              data: (subjects) {
                if (subjects.isEmpty) {
                  return const Text(
                    'No subjects downloaded yet.',
                    style: TextStyle(color: AppColors.textSecondary),
                  );
                }
                return Column(
                  children: [
                    for (final subject in subjects.take(4))
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const Icon(
                            Icons.menu_book_outlined,
                            color: AppColors.primaryBlue,
                          ),
                          title: Text(subject.name),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TopicListScreen(subject: subject),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            const StreakCalendarCard(),
            const SizedBox(height: 16),
            GoldCtaButton(
              label: 'Practice My Weak Topics',
              icon: Icons.auto_graph,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdaptivePracticeScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
