import '../services/api_client.dart';

class AiTutorMessage {
  final String role; // 'user' | 'assistant'
  final String content;

  const AiTutorMessage({required this.role, required this.content});

  Map<String, String> toHistoryJson() => {'role': role, 'content': content};
}

/// AI Tutor is intentionally network-only — there is no offline fallback,
/// per the API contract this endpoint requires connectivity and is rate
/// limited server-side (20/hour/student).
class AiTutorRepository {
  final ApiClient _apiClient;

  AiTutorRepository(this._apiClient);

  Future<String> ask({
    required String question,
    String? topicId,
    List<AiTutorMessage> history = const [],
  }) {
    return _apiClient.aiTutor(
      question: question,
      topicId: topicId,
      history: history.map((m) => m.toHistoryJson()).toList(),
    );
  }
}
