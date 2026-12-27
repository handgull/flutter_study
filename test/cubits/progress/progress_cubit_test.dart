import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../utils/mocks.dart';

void main() {
  late MockProgressRepository repository;

  setUpAll(() => registerFallbackValue(const StudyProgress()));

  setUp(() {
    repository = MockProgressRepository();
    when(() => repository.progress).thenReturn(const StudyProgress());
    when(() => repository.save(any())).thenAnswer((_) async {});
  });

  ProgressCubit build() => ProgressCubit(progressRepository: repository);

  blocTest<ProgressCubit, StudyProgress>(
    '[ProgressCubit] sends a wrong answer to the review, a right one away',
    build: build,
    act: (cubit) async {
      await cubit.answer('a#0', correct: false);
      await cubit.answer('a#1', correct: true);
      await cubit.answer('a#0', correct: true);
    },
    expect: () => const [
      StudyProgress(missedQuestions: {'a#0'}),
      StudyProgress(),
    ],
    verify: (_) => verify(() => repository.save(any())).called(2),
  );

  blocTest<ProgressCubit, StudyProgress>(
    '[ProgressCubit] completes a lesson once',
    build: build,
    act: (cubit) async {
      await cubit.completeLesson('a');
      await cubit.completeLesson('a');
    },
    expect: () => const [
      StudyProgress(completedLessons: {'a'}),
    ],
  );

  blocTest<ProgressCubit, StudyProgress>(
    '[ProgressCubit] keeps the progress in memory when saving fails',
    build: () {
      when(() => repository.save(any())).thenThrow(Exception('boom'));
      return build();
    },
    act: (cubit) => cubit.completeLesson('a'),
    expect: () => const [
      StudyProgress(completedLessons: {'a'}),
    ],
  );
}
