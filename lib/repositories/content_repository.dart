import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/repositories/repository.dart';
import 'package:flutter_study/services/content_service.dart';
import 'package:talker/talker.dart';

abstract interface class ContentRepository {
  /// Every chapter, in the order of the book.
  Future<List<Chapter>> fetchAll();
}

class ContentRepositoryImpl extends Repository implements ContentRepository {
  const ContentRepositoryImpl({
    required this.logger,
    required this.contentService,
  });

  @override
  final Talker logger;
  final ContentService contentService;

  @override
  Future<List<Chapter>> fetchAll() => guard(
    'Fetching the chapters',
    () => Future.wait([
      for (var number = 1; number <= K.chaptersCount; number++)
        contentService.fetchChapter(number),
    ]),
  );
}
