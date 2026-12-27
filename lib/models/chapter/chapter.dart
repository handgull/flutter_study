import 'package:flutter_study/models/enums/book_part.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chapter.freezed.dart';
part 'chapter.g.dart';

@freezed
abstract class Chapter with _$Chapter {
  const factory Chapter({
    /// 1-23 as in the book; its appendix is 24.
    required int number,
    required String title,
    required BookPart part,
    required String summary,
    required List<Lesson> lessons,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}
