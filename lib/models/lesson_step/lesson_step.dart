import 'package:flutter_study/models/lesson_block/lesson_block.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_step.freezed.dart';
part 'lesson_step.g.dart';

/// One idea, small enough to read in half a minute. The next step opens once
/// its question, if any, is answered.
@freezed
abstract class LessonStep with _$LessonStep {
  const factory LessonStep({
    required String title,
    required List<LessonBlock> blocks,
    QuizQuestion? question,
  }) = _LessonStep;

  factory LessonStep.fromJson(Map<String, dynamic> json) =>
      _$LessonStepFromJson(json);
}
