import 'package:isar/isar.dart';

import '../models/user.dart';
import '../services/api_client.dart';
import '../services/demo_data.dart';
import '../services/isar_service.dart';
import '../services/secure_storage_service.dart';
import '../services/sync_service.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final SecureStorageService _secureStorage;
  final SyncService _syncService;
  final Isar _isar;

  AuthRepository({
    required ApiClient apiClient,
    required SecureStorageService secureStorage,
    required SyncService syncService,
    required Isar isar,
  }) : _apiClient = apiClient,
       _secureStorage = secureStorage,
       _syncService = syncService,
       _isar = isar;

  Future<User> login({required String email, required String password}) {
    final demoUser = DemoData.userFor(email: email, password: password);
    if (demoUser != null) return _loginDemo(demoUser);
    return _authenticate(
      () => _apiClient.login(email: email, password: password),
    );
  }

  Future<User> register({
    required String name,
    required String email,
    required String password,
    String role = 'student',
    String? level,
    String? schoolName,
  }) {
    return _authenticate(
      () => _apiClient.register(
        name: name,
        email: email,
        password: password,
        role: role,
        level: level,
        schoolName: schoolName,
      ),
    );
  }

  Future<User> _authenticate(
    Future<Map<String, dynamic>> Function() call,
  ) async {
    final response = await call();
    final user = User.fromJson(response['user'] as Map<String, dynamic>);
    final token = response['token'] as String;
    await _secureStorage.saveSession(token, user);
    // Seed the local database immediately so curriculum content is
    // available offline from the very first session.
    await _syncService.initialFullSync();
    return user;
  }

  /// Bypasses the network entirely: saves a sentinel token and seeds Isar
  /// directly, so the demo works even when the real backend is down.
  Future<User> _loginDemo(User user) async {
    await _secureStorage.saveSession(DemoData.token, user);
    await DemoData.seedContent(_isar);
    return user;
  }

  Future<User?> currentUser() => _secureStorage.readUser();

  Future<bool> isLoggedIn() async {
    final token = await _secureStorage.readToken();
    return token != null;
  }

  Future<bool> isDemo() async {
    final token = await _secureStorage.readToken();
    return token == DemoData.token;
  }

  Future<void> logout() async {
    await _secureStorage.clear();
    // Prevents the next student to use this device from seeing a previous
    // student's cached content and progress.
    await IsarService.clearAll(_isar);
  }
}
