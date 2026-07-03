import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/content_providers.dart';
import '../../repositories/content_repository.dart';
import '../../theme/app_colors.dart';
import '../../widgets/bookmark_button.dart';
import '../../widgets/empty_state.dart';

/// Every question the student has flagged "revisit this later", across all
/// subjects — see `Bookmark`'s doc comment for why this is a separate
/// local-only collection rather than a field on `Question`.
class BookmarkedQuestionsScreen extends ConsumerWidget {
  const BookmarkedQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarksAsync = ref.watch(bookmarkedQuestionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarked Questions')),
      body: bookmarksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (bookmarks) {
          if (bookmarks.isEmpty) {
            return const EmptyState(
              icon: Icons.bookmark_outline,
              message:
                  "You haven't bookmarked any questions yet. Tap the bookmark icon on a question to save it here.",
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: bookmarks.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) =>
                _BookmarkedTile(bookmarked: bookmarks[index]),
          );
        },
      ),
    );
  }
}

class _BookmarkedTile extends StatelessWidget {
  final BookmarkedQuestion bookmarked;

  const _BookmarkedTile({required this.bookmarked});

  @override
  Widget build(BuildContext context) {
    final question = bookmarked.question;
    final breadcrumb = [
      bookmarked.subjectName,
      bookmarked.topicName,
    ].whereType<String>().join(' · ');

    return Card(
      child: ExpansionTile(
        title: Text(question.text),
        subtitle: breadcrumb.isEmpty
            ? null
            : Text(
                breadcrumb,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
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
