import 'package:dio/dio.dart';

import 'api_exception.dart';
import 'demo_data.dart';
import 'secure_storage_service.dart';

/// Default matches the backend's local dev port; override per-build with
/// `--dart-define=API_BASE_URL=https://...`.
const String _defaultBaseUrl = 'http://localhost:3000/api/v1';

/// dio-based HTTP client. dio is used (over the bare `http` package)
/// specifically for its interceptor pipeline: every authenticated request
/// needs a bearer token injected, and requests are typed/normalized into
/// [ApiException] in one place rather than at every call site.
class ApiClient {
  final Dio _dio;
  final SecureStorageService _secureStorage;

  ApiClient({Dio? dio, SecureStorageService? secureStorage})
    : _secureStorage = secureStorage ?? SecureStorageService(),
      _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: const String.fromEnvironment(
                'API_BASE_URL',
                defaultValue: _defaultBaseUrl,
              ),
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _secureStorage.readToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  Future<T> _run<T>(
    Future<Response> Function() call,
    T Function(dynamic data) map,
  ) async {
    try {
      final response = await call();
      return map(response.data);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final serverMessage = e.response?.data is Map
          ? (e.response?.data['message'] as String?)
          : null;
      throw ApiException(
        serverMessage ?? e.message ?? 'Network request failed',
        statusCode: status,
      );
    }
  }

  // ---- Auth ----

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String role,
    String? level,
    String? schoolName,
  }) {
    return _run(
      () => _dio.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'role': role,
          if (level != null) 'level': level,
          if (schoolName != null) 'school_name': schoolName,
        },
      ),
      (data) => data as Map<String, dynamic>,
    );
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) {
    return _run(
      () => _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      ),
      (data) => data as Map<String, dynamic>,
    );
  }

  // ---- Sync ----

  Future<Map<String, dynamic>> syncPull({String? lastSync}) {
    return _run(
      () => _dio.get(
        '/sync/pull',
        queryParameters: lastSync != null ? {'last_sync': lastSync} : null,
      ),
      (data) => data as Map<String, dynamic>,
    );
  }

  Future<Map<String, dynamic>> syncPush(List<Map<String, dynamic>> attempts) {
    return _run(
      () => _dio.post('/sync/push', data: {'attempts': attempts}),
      (data) => data as Map<String, dynamic>,
    );
  }

  // ---- AI Tutor ----

  Future<String> aiTutor({
    required String question,
    String? topicId,
    List<Map<String, String>>? history,
  }) {
    return _run(
      () => _dio.post(
        '/ai/tutor',
        data: {
          'question': question,
          if (topicId != null) 'topic_id': topicId,
          if (history != null) 'history': history,
        },
      ),
      (data) => (data as Map<String, dynamic>)['reply'] as String,
    );
  }

  // ---- Content ----

  Future<List<dynamic>> getSubjects() {
    return _run(() => _dio.get('/subjects'), (data) => data as List<dynamic>);
  }

  Future<List<dynamic>> getTopics({required String subjectId}) {
    return _run(
      () => _dio.get('/topics', queryParameters: {'subject_id': subjectId}),
      (data) => data as List<dynamic>,
    );
  }

  Future<List<dynamic>> getQuestions({required String topicId}) {
    return _run(
      () => _dio.get('/questions', queryParameters: {'topic_id': topicId}),
      (data) => data as List<dynamic>,
    );
  }

  Future<List<dynamic>> getQuizzes() {
    return _run(() => _dio.get('/quizzes'), (data) => data as List<dynamic>);
  }

  // ---- Adaptive practice ----

  /// Adaptive selection and the whole teacher dashboard are always
  /// server-driven — there's no local cache to fall back on offline, so a
  /// demo session (identified by its sentinel token) is served canned data
  /// here instead of hitting the network at all.
  Future<bool> _isDemoSession() async =>
      await _secureStorage.readToken() == DemoData.token;

  Future<Map<String, dynamic>> adaptiveQuiz({
    String? subjectId,
    int? questionCount,
  }) async {
    if (await _isDemoSession()) {
      return DemoData.adaptiveQuiz(
        subjectId: subjectId,
        questionCount: questionCount,
      );
    }
    return _run(
      () => _dio.post(
        '/quizzes/adaptive',
        data: {
          if (subjectId != null) 'subject_id': subjectId,
          if (questionCount != null) 'question_count': questionCount,
        },
      ),
      (data) => data as Map<String, dynamic>,
    );
  }

  // ---- Teacher/Admin dashboard ----

  Future<List<dynamic>> dashboardStudents({String? level}) async {
    if (await _isDemoSession()) {
      return DemoData.dashboardStudents(level: level);
    }
    return _run(
      () => _dio.get(
        '/dashboard/students',
        queryParameters: level != null ? {'level': level} : null,
      ),
      (data) => data as List<dynamic>,
    );
  }

  Future<Map<String, dynamic>> dashboardStudentDetail(String id) async {
    if (await _isDemoSession()) {
      return DemoData.dashboardStudentDetail(id);
    }
    return _run(
      () => _dio.get('/dashboard/students/$id'),
      (data) => data as Map<String, dynamic>,
    );
  }

  Future<List<dynamic>> dashboardGaps({String? subjectId}) async {
    if (await _isDemoSession()) {
      return DemoData.dashboardGaps(subjectId: subjectId);
    }
    return _run(
      () => _dio.get(
        '/dashboard/gaps',
        queryParameters: subjectId != null ? {'subject_id': subjectId} : null,
      ),
      (data) => data as List<dynamic>,
    );
  }
}
