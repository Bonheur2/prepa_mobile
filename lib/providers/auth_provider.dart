import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user.dart';
import 'core_providers.dart';

/// `state.value == null` means signed out; a present [User] means signed
/// in. `AsyncValue.loading`/`.error` cover the in-flight login/register
/// request so screens can show a spinner or error without extra state.
class AuthNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    final repo = ref.watch(authRepositoryProvider);
    if (!await repo.isLoggedIn()) return null;
    final user = await repo.currentUser();
    if (user != null) {
      // Resume the reconnect-triggered sync cycle for an already-signed-in
      // session (e.g. app restart) — unless it's a demo session, which has
      // no real backend to sync with.
      if (await repo.isDemo()) {
        ref.read(syncServiceProvider).enterDemoMode();
      } else {
        ref.read(syncServiceProvider).start();
      }
    }
    return user;
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final user = await repo.login(email: email, password: password);
      if (await repo.isDemo()) {
        ref.read(syncServiceProvider).enterDemoMode();
      } else {
        await ref.read(syncServiceProvider).start();
      }
      return user;
    });
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? level,
    String? schoolName,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await ref
          .read(authRepositoryProvider)
          .register(
            name: name,
            email: email,
            password: password,
            role: 'student',
            level: level,
            schoolName: schoolName,
          );
      await ref.read(syncServiceProvider).start();
      return user;
    });
  }

  Future<void> logout() async {
    await ref.read(syncServiceProvider).stop();
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);

/// Whether the signed-in session is the offline demo (vs a real backend
/// account). Re-evaluated whenever [authProvider] changes so it stays in
/// sync across login/logout.
final isDemoSessionProvider = FutureProvider<bool>((ref) async {
  ref.watch(authProvider);
  return ref.watch(authRepositoryProvider).isDemo();
});
