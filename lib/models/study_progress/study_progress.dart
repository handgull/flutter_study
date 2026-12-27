import 'package:freezed_annotation/freezed_annotation.dart';

part 'study_progress.freezed.dart';

@freezed
abstract class StudyProgress with _$StudyProgress {
  const factory StudyProgress({
    /// Ids of the lessons whose questions were all answered.
    @Default({}) Set<String> completedLessons,

    /// Ids of the questions last answered wrong: what the review asks again.
    @Default({}) Set<String> missedQuestions,
  }) = _StudyProgress;
}
