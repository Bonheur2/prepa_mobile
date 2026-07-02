import 'package:isar/isar.dart';

part 'sync_meta.g.dart';

/// Singleton row (fixed id 0) holding the last successful `server_timestamp`
/// returned by the sync endpoints, so `/sync/pull` can request only deltas.
@collection
class SyncMeta {
  Id id = 0;

  String? lastSyncTimestamp;
}
