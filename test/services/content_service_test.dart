import 'package:flutter/services.dart';
import 'package:flutter_study/extensions/book_extensions.dart';
import 'package:flutter_study/services/content_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../utils/content.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('[ContentService] reads the real book, as the app ships it', () async {
    final book = await ContentServiceImpl(
      bundle: rootBundle,
      language: contentFolder.uri.pathSegments.lastWhere((s) => s.isNotEmpty),
    ).fetchBook();

    expect(book.title, isNotEmpty);
    expect([
      for (final chapter in book.chapters) chapter.number,
    ], chapterNumbers);
  });
}
