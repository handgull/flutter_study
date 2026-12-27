import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_block.freezed.dart';
part 'lesson_block.g.dart';

/// A piece of a lesson, in reading order. Every text accepts `code` and
/// **bold**; [TextBlock.text] and [DetailsBlock.text] also paragraphs and
/// "- " lists.
@Freezed(unionKey: 'type')
sealed class LessonBlock with _$LessonBlock {
  const factory LessonBlock.text({required String text}) = TextBlock;

  /// A common mistake, or a practice worth remembering.
  const factory LessonBlock.note({required String text}) = NoteBlock;

  /// What can wait: closed until the reader asks for it.
  const factory LessonBlock.details({
    required String title,
    required String text,
  }) = DetailsBlock;

  const factory LessonBlock.code({
    required String title,
    required String code,

    /// The lines of the code to look at; the rest is folded.
    String? focus,
    @Default('dart') String language,
    @Default(CodeRuntime.none) CodeRuntime runtime,
  }) = CodeBlock;

  const factory LessonBlock.table({
    required List<String> headers,
    required List<List<String>> rows,
  }) = TableBlock;

  factory LessonBlock.fromJson(Map<String, dynamic> json) =>
      _$LessonBlockFromJson(json);
}
