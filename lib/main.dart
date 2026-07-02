import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/user.dart';
import 'providers/auth_provider.dart';
import 'providers/core_providers.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/teacher/teacher_dashboard_screen.dart';
import 'services/isar_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Isar.open() is async, so it happens once here before runApp rather than
  // inside a provider — every other provider reads the already-open
  // instance via isarProvider's override below.
  final isar = await IsarService.open();

  runApp(
    ProviderScope(
      overrides: [isarProvider.overrideWithValue(isar)],
      child: const PrepaApp(),
    ),
  );
}

class PrepaApp extends StatelessWidget {
  const PrepaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PREPA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AuthGate(),
    );
  }
}

/// Routes by auth + role: signed out -> Login, student -> Home,
/// teacher/admin -> the role-gated Teacher Dashboard.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return authState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        body: Center(child: Text('Something went wrong: $error')),
      ),
      data: (user) {
        if (user == null) return const LoginScreen();
        return switch (user.role) {
          UserRole.student => const HomeScreen(),
          UserRole.teacher || UserRole.admin => const TeacherDashboardScreen(),
        };
      },
    );
  }
}
