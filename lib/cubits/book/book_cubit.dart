import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/models/book/book.dart';
import 'package:flutter_study/repositories/content_repository.dart';

part 'book_state.dart';

class BookCubit extends Cubit<BookState> {
  BookCubit({required this.contentRepository})
    : super(const LoadingBookState());

  final ContentRepository contentRepository;

  Future<void> load() async {
    emit(const LoadingBookState());
    try {
      emit(LoadedBookState(book: await contentRepository.fetchBook()));
    } catch (_) {
      emit(const ErrorBookState());
    }
  }
}

extension BookCubitExtension on BuildContext {
  BookCubit get bookCubit => read<BookCubit>();
}
