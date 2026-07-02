import '../services/api_client.dart';

/// Teacher/admin dashboard data is fetched live — it reflects the whole
/// class's server-side state, not something one device can meaningfully
/// cache offline like a student's own curriculum content.
class DashboardRepository {
  final ApiClient _apiClient;

  DashboardRepository(this._apiClient);

  Future<List<dynamic>> students({String? level}) {
    return _apiClient.dashboardStudents(level: level);
  }

  Future<Map<String, dynamic>> studentDetail(String id) {
    return _apiClient.dashboardStudentDetail(id);
  }

  Future<List<dynamic>> gaps({String? subjectId}) {
    return _apiClient.dashboardGaps(subjectId: subjectId);
  }
}
