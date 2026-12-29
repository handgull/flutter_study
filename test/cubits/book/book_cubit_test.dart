import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_study/cubits/book/book_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/models/book_fixtures.dart';
import '../../utils/mocks.dart';

void main() {
  late MockContentRepository repository;

  setUp(() => repository = MockContentRepository());

  BookCubit build() => BookCubit(contentRepository: repository);

  blocTest<BookCubit, BookState>(
    '[BookCubit] emits Loaded with the book read',
    build: () {
      when(repository.fetchBook).thenAnswer((_) async => bookFixture);
      return build();
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<LoadingBookState>(),
      isA<LoadedBookState>().having((state) => state.book, 'book', bookFixture),
    ],
  );

  blocTest<BookCubit, BookState>(
    '[BookCubit] emits Error when the repository throws',
    build: () {
      when(repository.fetchBook).thenThrow(Exception('boom'));
      return build();
    },
    act: (cubit) => cubit.load(),
    expect: () => [isA<LoadingBookState>(), isA<ErrorBookState>()],
  );
}
