import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/content_providers.dart';
import '../providers/core_providers.dart';
import '../theme/app_colors.dart';

/// Toggle for "revisit this question later" — local-only, never synced (see
/// `Bookmark`'s doc comment). Safe to drop into any question-bearing screen.
class BookmarkButton extends ConsumerWidget {
  final String questionServerId;

  const BookmarkButton({super.key, required this.questionServerId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBookmarked =
        ref.watch(isBookmarkedProvider(questionServerId)).valueOrNull ?? false;

    return IconButton(
      icon: Icon(
        isBookmarked ? Icons.bookmark : Icons.bookmark_border,
        color: isBookmarked ? AppColors.gold : AppColors.textSecondary,
      ),
      tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark this question',
      onPressed: () =>
          ref.read(bookmarkRepositoryProvider).toggle(questionServerId),
    );
  }
}
