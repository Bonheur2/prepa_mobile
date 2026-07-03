import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../models/attempt.dart';
import '../models/bookmark.dart';
import '../models/past_paper.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/quiz_question.dart';
import '../models/subject.dart';
import '../models/sync_meta.dart';
import '../models/topic.dart';

/// Opens (and memoizes) the single on-device Isar instance every
/// repository reads from and writes to.
class IsarService {
  static Isar? _instance;

  static Future<Isar> open() async {
    if (_instance != null) return _instance!;
    final dir = await getApplicationDocumentsDirectory();
    _instance = await Isar.open([
      SubjectSchema,
      TopicSchema,
      PastPaperSchema,
      QuestionSchema,
      QuizSchema,
      QuizQuestionSchema,
      AttemptSchema,
      SyncMetaSchema,
      BookmarkSchema,
    ], directory: dir.path);
    return _instance!;
  }

  /// Wipes all local content and progress. Called on logout so the next
  /// login starts from a clean slate.
  static Future<void> clearAll(Isar isar) async {
    await isar.writeTxn(() => isar.clear());
  }
}
