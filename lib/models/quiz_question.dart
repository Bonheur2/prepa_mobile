import 'package:isar/isar.dart';

part 'quiz_question.g.dart';

@collection
class QuizQuestion {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serverId;

  @Index()
  late String quizServerId;

  @Index()
  late String questionServerId;

  int order = 0;

  QuizQuestion();

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion()
      ..serverId = json['id'].toString()
      ..quizServerId = json['quiz_id'].toString()
      ..questionServerId = json['question_id'].toString()
      ..order = json['order'] as int? ?? 0;
  }
}
