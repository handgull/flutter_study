import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/repositories/progress_repository.dart';

class ProgressCubit extends Cubit<StudyProgress> {
  ProgressCubit({required this.progressRepository})
    : super(progressRepository.progress);

  final ProgressRepository progressRepository;

  Future<void> completeLesson(String id) =>
      _save(state.copyWith(completedLessons: {...state.completedLessons, id}));

  /// A wrong answer sends the question to the review, a right one frees it.
  Future<void> answer(String questionId, {required bool correct}) => _save(
    state.copyWith(
      missedQuestions: correct
          ? state.missedQuestions.difference({questionId})
          : {...state.missedQuestions, questionId},
    ),
  );

  Future<void> _save(StudyProgress progress) async {
    if (progress == state) return;
    emit(progress);
    try {
      await progressRepository.save(progress);
    } catch (_) {
      // Logged by the repository. The session goes on from memory, and the
      // next answer saves everything again.
    }
  }
}

extension ProgressCubitExtension on BuildContext {
  ProgressCubit get progressCubit => read<ProgressCubit>();
}
