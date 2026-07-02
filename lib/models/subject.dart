import 'package:isar/isar.dart';

part 'subject.g.dart';

@collection
class Subject {
  Id id = Isar.autoIncrement;

  /// Server-issued UUID. Deltas from `/sync/pull` are upserted by this
  /// field, never by the local autoIncrement `id`.
  @Index(unique: true, replace: true)
  late String serverId;

  late String name;
  late String level;
  String? description;

  Subject();

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject()
      ..serverId = json['id'].toString()
      ..name = json['name'] as String
      ..level = json['level'] as String? ?? ''
      ..description = json['description'] as String?;
  }
}
