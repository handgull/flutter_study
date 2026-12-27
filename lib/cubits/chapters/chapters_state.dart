part of 'chapters_cubit.dart';

sealed class ChaptersState {
  const ChaptersState();
}

class LoadingChaptersState extends ChaptersState {
  const LoadingChaptersState();
}

class LoadedChaptersState extends ChaptersState {
  const LoadedChaptersState({required this.chapters});

  final List<Chapter> chapters;
}

class ErrorChaptersState extends ChaptersState {
  const ErrorChaptersState();
}
