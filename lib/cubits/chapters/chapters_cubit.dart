import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/repositories/content_repository.dart';

part 'chapters_state.dart';

class ChaptersCubit extends Cubit<ChaptersState> {
  ChaptersCubit({required this.contentRepository})
    : super(const LoadingChaptersState());

  final ContentRepository contentRepository;

  Future<void> load() async {
    emit(const LoadingChaptersState());
    try {
      emit(LoadedChaptersState(chapters: await contentRepository.fetchAll()));
    } catch (_) {
      emit(const ErrorChaptersState());
    }
  }
}

extension ChaptersCubitExtension on BuildContext {
  ChaptersCubit get chaptersCubit => read<ChaptersCubit>();
}
