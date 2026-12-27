import 'package:flutter_study/models/book_update/book_update.dart';
import 'package:flutter_study/models/exercise/exercise.dart';
import 'package:flutter_study/models/lesson_step/lesson_step.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson.freezed.dart';
part 'lesson.g.dart';

@freezed
abstract class Lesson with _$Lesson {
  const factory Lesson({
    /// Two digits of chapter, two of lesson: `02-01`.
    required String id,
    required String title,

    /// What the reader can do once done, in one sentence.
    required String goal,

    /// The entries of the book's index it covers, and their pages.
    required List<String> bookSections,
    required String bookPages,
    required List<LessonStep> steps,
    required List<String> takeaways,
    @Default([]) List<BookUpdate> updates,
    Exercise? exercise,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}
