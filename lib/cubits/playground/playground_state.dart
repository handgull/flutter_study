part of 'playground_cubit.dart';

sealed class PlaygroundState {
  const PlaygroundState();
}

class ClosedPlaygroundState extends PlaygroundState {
  const ClosedPlaygroundState();
}

class OpenPlaygroundState extends PlaygroundState {
  const OpenPlaygroundState({
    required this.title,
    required this.code,
    required this.runtime,
  });

  final String title;
  final String code;
  final CodeRuntime runtime;
}
