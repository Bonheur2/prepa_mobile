import 'package:isar/isar.dart';

part 'past_paper.g.dart';

@collection
class PastPaper {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String serverId;

  @Index()
  late String subjectServerId;

  late String title;
  int? year;
  String? fileUrl;

  PastPaper();

  factory PastPaper.fromJson(Map<String, dynamic> json) {
    return PastPaper()
      ..serverId = json['id'].toString()
      ..subjectServerId = json['subject_id'].toString()
      ..title = json['title'] as String? ?? ''
      ..year = json['year'] as int?
      ..fileUrl = json['file_url'] as String?;
  }
}
