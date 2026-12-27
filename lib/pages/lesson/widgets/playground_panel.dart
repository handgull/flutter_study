import 'package:flutter_study/cubits/playground/playground_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:flutter_study/widgets/support/playground_frame.dart';
import 'package:material_ui/material_ui.dart';

class PlaygroundPanel extends StatelessWidget {
  const PlaygroundPanel({required this.state, super.key});

  final OpenPlaygroundState state;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      border: Border(left: BorderSide(color: context.theme.dividerColor)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: K.pagesPadding,
            vertical: K.contentPadding,
          ),
          child: Row(
            children: [
              Expanded(
                child: LessonText(
                  state.title,
                  style: context.theme.textTheme.titleMedium.bold,
                ),
              ),
              IconButton(
                onPressed: context.playgroundCubit.hide,
                icon: const Icon(Icons.close),
                tooltip: context.t?.closePlayground ?? 'CLOSE_PLAYGROUND',
              ),
            ],
          ),
        ),
        Expanded(
          child: PlaygroundFrame(code: state.code, runtime: state.runtime),
        ),
      ],
    ),
  );
}
