import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chapter.freezed.dart';
part 'chapter.g.dart';

@freezed
abstract class Chapter with _$Chapter {
  const factory Chapter({
    /// Its place in the book, and in the name of its file.
    required int number,

    required String title,
    required String summary,
    required List<Lesson> lessons,

    /// What to call it instead of "chapter" and number: an appendix.
    String? label,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}
