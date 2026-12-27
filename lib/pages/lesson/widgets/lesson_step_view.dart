import 'package:flutter_study/cubits/playground/playground_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/models/lesson_step/lesson_step.dart';
import 'package:flutter_study/pages/lesson/widgets/lesson_block_view.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:flutter_study/widgets/quiz_card.dart';
import 'package:material_ui/material_ui.dart';

class LessonStepView extends StatelessWidget {
  const LessonStepView({
    required this.step,
    required this.onAnswered,
    super.key,
  });

  final LessonStep step;
  final void Function(bool correct) onAnswered;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: K.pagesPadding * 1.5,
    children: [
      Semantics(
        header: true,
        child: LessonText(
          step.title,
          style: context.theme.textTheme.titleLarge.bold,
        ),
      ),
      for (final block in step.blocks) LessonBlockView(block: block),
      if (step.question case final question?)
        QuizCard(
          question: question,
          onAnswered: onAnswered,
          onTry: (code) => context.playgroundCubit.open(
            title: step.title,
            code: code,
            runtime: CodeRuntime.dart,
          ),
        ),
    ],
  );
}
