import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/book/book.dart';

abstract interface class ContentService {
  Future<Book> fetchBook();
}

class ContentServiceImpl implements ContentService {
  const ContentServiceImpl({required this.bundle, required this.language});

  final AssetBundle bundle;

  /// The folder of the book: `it`.
  final String language;

  @override
  Future<Book> fetchBook() async {
    final book = await _read('book');
    return Book.fromJson({
      ...book,
      'parts': [
        for (final part in (book['parts'] as List).cast<Map<String, dynamic>>())
          {
            ...part,
            'chapters': await Future.wait([
              for (final number in part['chapters'] as List)
                _read('chapter_${'$number'.padLeft(2, '0')}'),
            ]),
          },
      ],
    });
  }

  Future<Map<String, dynamic>> _read(String name) async =>
      jsonDecode(
            await bundle.loadString(
              '${K.contentFolder}/$language/$name.json',
              cache: false,
            ),
          )
          as Map<String, dynamic>;
}
