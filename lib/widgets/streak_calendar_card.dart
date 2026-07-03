import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/content_providers.dart';
import '../repositories/content_repository.dart';
import '../theme/app_colors.dart';

const _weekdayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

/// Compact month calendar marking every day the student practiced on, plus
/// the current consecutive-day streak.
class StreakCalendarCard extends ConsumerStatefulWidget {
  const StreakCalendarCard({super.key});

  @override
  ConsumerState<StreakCalendarCard> createState() => _StreakCalendarCardState();
}

class _StreakCalendarCardState extends ConsumerState<StreakCalendarCard> {
  late DateTime _visibleMonth = DateTime(
    DateTime.now().year,
    DateTime.now().month,
  );

  void _shiftMonth(int delta) {
    setState(
      () => _visibleMonth = DateTime(
        _visibleMonth.year,
        _visibleMonth.month + delta,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final streakAsync = ref.watch(practiceStreakProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: streakAsync.when(
          loading: () => const SizedBox(
            height: 32,
            child: Center(
              child: SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
          error: (error, _) => Text(
            'Error: $error',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          data: (streak) => _content(context, streak),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, PracticeStreak streak) {
    final today = DateTime.now();
    final isCurrentMonth =
        _visibleMonth.year == today.year && _visibleMonth.month == today.month;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(
              Icons.local_fire_department,
              color: AppColors.gold,
              size: 18,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                streak.currentStreak == 0
                    ? 'Practice today to start a streak'
                    : '${streak.currentStreak}-day streak',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
            _MonthNav(
              label: _monthLabel(_visibleMonth),
              onPrevious: () => _shiftMonth(-1),
              onNext: isCurrentMonth ? null : () => _shiftMonth(1),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final label in _weekdayLabels)
              Expanded(
                child: Center(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        ),
        _monthGrid(_visibleMonth, streak.practicedDates, today),
      ],
    );
  }

  Widget _monthGrid(
    DateTime month,
    Set<DateTime> practicedDates,
    DateTime today,
  ) {
    final firstOfMonth = DateTime(month.year, month.month);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    // Monday-first week; DateTime.weekday is Monday=1..Sunday=7.
    final leadingBlanks = firstOfMonth.weekday - 1;
    final todayDateOnly = DateTime(today.year, today.month, today.day);

    return GridView.count(
      crossAxisCount: 7,
      childAspectRatio: 1.7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (var i = 0; i < leadingBlanks; i++) const SizedBox.shrink(),
        for (var day = 1; day <= daysInMonth; day++)
          _DayCell(
            day: day,
            isToday: DateTime(month.year, month.month, day) == todayDateOnly,
            isFuture: DateTime(
              month.year,
              month.month,
              day,
            ).isAfter(todayDateOnly),
            practiced: practicedDates.contains(
              DateTime(month.year, month.month, day),
            ),
          ),
      ],
    );
  }

  static String _monthLabel(DateTime month) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${names[month.month - 1]} ${month.year}';
  }
}

class _MonthNav extends StatelessWidget {
  final String label;
  final VoidCallback onPrevious;
  final VoidCallback? onNext;

  const _MonthNav({
    required this.label,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _NavIcon(icon: Icons.chevron_left, onPressed: onPrevious),
        SizedBox(
          width: 60,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        _NavIcon(icon: Icons.chevron_right, onPressed: onNext),
      ],
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const _NavIcon({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: 16),
      onPressed: onPressed,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
    );
  }
}

class _DayCell extends StatelessWidget {
  final int day;
  final bool isToday;
  final bool isFuture;
  final bool practiced;

  const _DayCell({
    required this.day,
    required this.isToday,
    required this.isFuture,
    required this.practiced,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(1.5),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: practiced ? AppColors.gold : null,
          border: isToday
              ? Border.all(color: AppColors.primaryBlue, width: 1.5)
              : null,
        ),
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 10,
            fontWeight: practiced || isToday
                ? FontWeight.w700
                : FontWeight.normal,
            color: isFuture
                ? AppColors.textSecondary.withValues(alpha: 0.5)
                : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
