// Pure-Dart/widget-level tests that don't touch the native Isar binary.
// Isar-backed flows (SyncService, repositories) are exercised on-device via
// `flutter run` — `isar_flutter_libs` bundles the native library into the
// app package there, whereas `flutter test` runs on the bare host VM and
// would need that binary vendored in manually to test against a real DB.

import 'package:flutter_test/flutter_test.dart';

import 'package:prepa_mobile/models/attempt.dart';
import 'package:prepa_mobile/theme/app_colors.dart';
import 'package:prepa_mobile/theme/app_theme.dart';

void main() {
  test('Attempt.toPushJson matches the /sync/push contract', () {
    final attempt = Attempt()
      ..clientId = 'client-uuid-123'
      ..questionServerId = 'q-1'
      ..quizServerId = 'quiz-1'
      ..studentAnswer = 'B'
      ..isCorrect = true
      ..timeSpentSeconds = 42
      ..attemptedAt = DateTime.utc(2026, 1, 1, 12);

    expect(attempt.toPushJson(), {
      'id': 'client-uuid-123',
      'question_id': 'q-1',
      'quiz_id': 'quiz-1',
      'student_answer': 'B',
      'is_correct': true,
      'time_spent_seconds': 42,
      'attempted_at': '2026-01-01T12:00:00.000Z',
    });
  });

  test('Attempt.toPushJson omits optional fields when absent', () {
    final attempt = Attempt()
      ..clientId = 'client-uuid-456'
      ..questionServerId = 'q-2'
      ..studentAnswer = 'A'
      ..isCorrect = false
      ..attemptedAt = DateTime.utc(2026, 1, 1);

    final json = attempt.toPushJson();
    expect(json.containsKey('quiz_id'), isFalse);
    expect(json.containsKey('time_spent_seconds'), isFalse);
  });

  test('AppTheme wires primary/secondary to the NESA blue/gold palette', () {
    final scheme = AppTheme.light.colorScheme;
    expect(scheme.primary, AppColors.primaryBlue);
    expect(scheme.secondary, AppColors.gold);
    expect(AppTheme.light.scaffoldBackgroundColor, AppColors.background);
  });
}
