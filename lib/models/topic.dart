import 'package:isar/isar.dart';

part 'topic.g.dart';

@collection
class Topic {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serverId;

  @Index()
  late String subjectServerId;

  late String name;
  String? description;
  int order = 0;

  Topic();

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic()
      ..serverId = json['id'].toString()
      ..subjectServerId = json['subject_id'].toString()
      ..name = json['name'] as String
      ..description = json['description'] as String?
      ..order = json['order'] as int? ?? 0;
  }
}
