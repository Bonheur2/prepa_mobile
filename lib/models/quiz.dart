import 'package:isar/isar.dart';

part 'quiz.g.dart';

@collection
class Quiz {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serverId;

  @Index()
  String? subjectServerId;

  late String title;
  String? type;
  DateTime? createdAt;

  Quiz();

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz()
      ..serverId = json['id'].toString()
      ..subjectServerId = json['subject_id']?.toString()
      ..title = json['title'] as String? ?? ''
      ..type = json['type'] as String?
      ..createdAt = json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null;
  }
}
