import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

/// Code to complete in the playground. A [CodeRuntime.dart] one checks itself:
/// its `main` throws until the solution is right.
@freezed
abstract class Exercise with _$Exercise {
  const factory Exercise({
    required String prompt,
    required CodeRuntime runtime,
    required String starter,
    required String solution,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}
