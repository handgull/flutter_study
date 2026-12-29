import 'package:flutter_study/models/book_part/book_part.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book.freezed.dart';
part 'book.g.dart';

/// All there is to study: `book.json`, with the chapters it names in place of
/// their numbers.
@freezed
abstract class Book with _$Book {
  const factory Book({
    required String title,

    /// What the reader finds here, in two sentences.
    required String intro,
    required List<BookPart> parts,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
}
