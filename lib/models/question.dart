import 'package:isar/isar.dart';

part 'question.g.dart';

@collection
class Question {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serverId;

  @Index()
  late String topicServerId;

  late String text;
  List<String> options = const [];
  late String correctAnswer;
  String? explanation;
  String? difficulty;

  Question();

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question()
      ..serverId = json['id'].toString()
      ..topicServerId = json['topic_id'].toString()
      ..text = json['text'] as String? ?? ''
      ..options =
          (json['options'] as List?)?.map((e) => e.toString()).toList() ??
          const []
      ..correctAnswer = json['correct_answer']?.toString() ?? ''
      ..explanation = json['explanation'] as String?
      ..difficulty = json['difficulty'] as String?;
  }
}
