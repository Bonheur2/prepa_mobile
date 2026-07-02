import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/core_providers.dart';
import '../services/sync_service.dart';
import '../theme/app_colors.dart';

/// Small, unobtrusive "Offline / Syncing… / Synced" dot + label. Never
/// blocks interaction — purely informational, per the offline-first spec.
class SyncStatusIndicator extends ConsumerWidget {
  const SyncStatusIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncStatusProvider).valueOrNull;

    final (Color color, String label, Widget? icon) = switch (status) {
      SyncStatus.offline => (AppColors.warning, 'Offline', null),
      SyncStatus.syncing => (
        AppColors.primaryBlueLight,
        'Syncing…',
        SizedBox(
          width: 8,
          height: 8,
          child: CircularProgressIndicator(
            strokeWidth: 1.5,
            color: AppColors.primaryBlueLight,
          ),
        ),
      ),
      SyncStatus.synced => (AppColors.success, 'Synced', null),
      SyncStatus.error => (AppColors.error, 'Sync failed', null),
      null => (AppColors.textSecondary, 'Starting…', null),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon ??
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
