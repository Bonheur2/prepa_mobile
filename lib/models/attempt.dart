import 'package:isar/isar.dart';

part 'attempt.g.dart';

@collection
class Attempt {
  Id id = Isar.autoIncrement;

  /// Client-generated UUID, sent as `id` in `POST /sync/push`. Generating it
  /// locally (rather than waiting on a server-issued id) is what makes push
  /// retries idempotent after a dropped connection.
  @Index(unique: true, replace: true)
  late String clientId;

  late String questionServerId;
  String? quizServerId;
  late String studentAnswer;
  late bool isCorrect;
  int? timeSpentSeconds;
  late DateTime attemptedAt;

  @Index()
  bool isSynced = false;

  Attempt();

  Map<String, dynamic> toPushJson() => {
    'id': clientId,
    'question_id': questionServerId,
    if (quizServerId != null) 'quiz_id': quizServerId,
    'student_answer': studentAnswer,
    'is_correct': isCorrect,
    if (timeSpentSeconds != null) 'time_spent_seconds': timeSpentSeconds,
    'attempted_at': attemptedAt.toUtc().toIso8601String(),
  };
}
