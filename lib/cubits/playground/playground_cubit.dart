import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';

part 'playground_state.dart';

/// The code in the playground of a lesson. It lives with the page.
class PlaygroundCubit extends Cubit<PlaygroundState> {
  PlaygroundCubit() : super(const ClosedPlaygroundState());

  void open({
    required String title,
    required String code,
    required CodeRuntime runtime,
  }) => emit(OpenPlaygroundState(title: title, code: code, runtime: runtime));

  void hide() => emit(const ClosedPlaygroundState());
}

extension PlaygroundCubitExtension on BuildContext {
  PlaygroundCubit get playgroundCubit => read<PlaygroundCubit>();
}
