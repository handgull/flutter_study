import 'package:flutter_study/models/book/book.dart';
import 'package:flutter_study/repositories/repository.dart';
import 'package:flutter_study/services/content_service.dart';
import 'package:talker/talker.dart';

abstract interface class ContentRepository {
  Future<Book> fetchBook();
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
  Future<Book> fetchBook() =>
      guard('Fetching the book', contentService.fetchBook);
}
