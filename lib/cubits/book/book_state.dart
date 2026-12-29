part of 'book_cubit.dart';

sealed class BookState {
  const BookState();
}

class LoadingBookState extends BookState {
  const LoadingBookState();
}

class LoadedBookState extends BookState {
  const LoadedBookState({required this.book});

  final Book book;
}

class ErrorBookState extends BookState {
  const ErrorBookState();
}
