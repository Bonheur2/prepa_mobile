import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core_providers.dart';

/// Teacher/admin dashboard providers. These are plain FutureProviders (not
/// streamed from Isar) because this data isn't cached offline — see
/// DashboardRepository.

final dashboardStudentsProvider = FutureProvider.autoDispose
    .family<List<dynamic>, String?>((ref, level) {
      return ref.watch(dashboardRepositoryProvider).students(level: level);
    });

final dashboardStudentDetailProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, String>((ref, studentId) {
      return ref
          .watch(dashboardRepositoryProvider)
          .studentDetail(studentId);
    });

final dashboardGapsProvider = FutureProvider.autoDispose
    .family<List<dynamic>, String?>((ref, subjectId) {
      return ref.watch(dashboardRepositoryProvider).gaps(subjectId: subjectId);
    });
