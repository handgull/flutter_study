import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_study/cubits/chapters/chapters_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/models/chapter_fixtures.dart';
import '../../utils/mocks.dart';

void main() {
  late MockContentRepository repository;

  setUp(() => repository = MockContentRepository());

  ChaptersCubit build() => ChaptersCubit(contentRepository: repository);

  blocTest<ChaptersCubit, ChaptersState>(
    '[ChaptersCubit] emits Loaded with the chapters read',
    build: () {
      when(repository.fetchAll).thenAnswer((_) async => chaptersFixture);
      return build();
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<LoadingChaptersState>(),
      isA<LoadedChaptersState>().having(
        (state) => state.chapters,
        'chapters',
        chaptersFixture,
      ),
    ],
  );

  blocTest<ChaptersCubit, ChaptersState>(
    '[ChaptersCubit] emits Error when the repository throws',
    build: () {
      when(repository.fetchAll).thenThrow(Exception('boom'));
      return build();
    },
    act: (cubit) => cubit.load(),
    expect: () => [isA<LoadingChaptersState>(), isA<ErrorChaptersState>()],
  );
}
