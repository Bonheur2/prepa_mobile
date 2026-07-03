import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../repositories/adaptive_repository.dart';
import '../repositories/ai_tutor_repository.dart';
import '../repositories/attempt_repository.dart';
import '../repositories/auth_repository.dart';
import '../repositories/bookmark_repository.dart';
import '../repositories/content_repository.dart';
import '../repositories/dashboard_repository.dart';
import '../services/api_client.dart';
import '../services/connectivity_service.dart';
import '../services/secure_storage_service.dart';
import '../services/sync_service.dart';

/// Isar is opened once in `main()` before `runApp` (it needs an `await`,
/// which providers can't do at construction time) and injected here via
/// `ProviderScope(overrides: [isarProvider.overrideWithValue(isar)])`.
final isarProvider = Provider<Isar>((ref) {
  throw UnimplementedError('isarProvider must be overridden in main()');
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(secureStorage: ref.watch(secureStorageServiceProvider));
});

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

final connectivityStatusProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(connectivityServiceProvider);
  return service.onStatusChange;
});

/// One SyncService per app session, reused across login/logout cycles.
final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService(
    isar: ref.watch(isarProvider),
    apiClient: ref.watch(apiClientProvider),
    connectivity: ref.watch(connectivityServiceProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});

final syncStatusProvider = StreamProvider<SyncStatus>((ref) {
  return ref.watch(syncServiceProvider).statusStream;
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    apiClient: ref.watch(apiClientProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
    syncService: ref.watch(syncServiceProvider),
    isar: ref.watch(isarProvider),
  );
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository(ref.watch(isarProvider));
});

final attemptRepositoryProvider = Provider<AttemptRepository>((ref) {
  return AttemptRepository(ref.watch(isarProvider));
});

final aiTutorRepositoryProvider = Provider<AiTutorRepository>((ref) {
  return AiTutorRepository(ref.watch(apiClientProvider));
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(apiClientProvider));
});

final adaptiveRepositoryProvider = Provider<AdaptiveRepository>((ref) {
  return AdaptiveRepository(
    apiClient: ref.watch(apiClientProvider),
    isar: ref.watch(isarProvider),
  );
});

final bookmarkRepositoryProvider = Provider<BookmarkRepository>((ref) {
  return BookmarkRepository(ref.watch(isarProvider));
});
