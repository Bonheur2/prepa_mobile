import 'package:isar/isar.dart';

part 'bookmark.g.dart';

/// A student's own local flag on a question ("revisit this later") — never
/// synced to the server. Kept as a separate collection rather than a field
/// on `Question` because `SyncService` fully replaces `Question` rows on
/// every pull (`putAll` keyed by the unique `serverId` index), which would
/// silently wipe any local-only field embedded there.
@collection
class Bookmark {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String questionServerId;

  late DateTime bookmarkedAt;

  Bookmark();
}
