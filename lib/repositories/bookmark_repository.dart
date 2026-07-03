import 'package:isar/isar.dart';

import '../models/bookmark.dart';

/// Owns the `Bookmark` collection itself (pure CRUD). Resolving a bookmark
/// into its full `Question` + topic/subject context lives on
/// `ContentRepository`, which already owns the join-heavy reads.
class BookmarkRepository {
  final Isar _isar;

  BookmarkRepository(this._isar);

  Stream<bool> watchIsBookmarked(String questionServerId) {
    return _isar.bookmarks
        .filter()
        .questionServerIdEqualTo(questionServerId)
        .watch(fireImmediately: true)
        .map((list) => list.isNotEmpty);
  }

  Future<void> toggle(String questionServerId) async {
    final existing = await _isar.bookmarks
        .filter()
        .questionServerIdEqualTo(questionServerId)
        .findFirst();

    await _isar.writeTxn(() async {
      if (existing != null) {
        await _isar.bookmarks.delete(existing.id);
      } else {
        await _isar.bookmarks.put(
          Bookmark()
            ..questionServerId = questionServerId
            ..bookmarkedAt = DateTime.now(),
        );
      }
    });
  }
}
