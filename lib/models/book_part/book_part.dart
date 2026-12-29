import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_part.freezed.dart';
part 'book_part.g.dart';

/// Chapters that go together, under a title of their own.
@freezed
abstract class BookPart with _$BookPart {
  const factory BookPart({
    required String title,
    required List<Chapter> chapters,
  }) = _BookPart;

  factory BookPart.fromJson(Map<String, dynamic> json) =>
      _$BookPartFromJson(json);
}
