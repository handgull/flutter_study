import 'package:flutter_study/cubits/playground/playground_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/exercise/exercise.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

class ExerciseCard extends StatelessWidget {
  const ExerciseCard({required this.exercise, super.key});

  final Exercise exercise;

  @override
  Widget build(BuildContext context) {
    final title = context.t?.exercise ?? 'EXERCISE';
    final solution = context.t?.solution ?? 'SOLUTION';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: K.pagesPadding,
      children: [
        LessonParagraphs(exercise.prompt),
        Wrap(
          spacing: K.pagesPadding,
          runSpacing: K.contentPadding,
          children: [
            ElevatedButton.icon(
              onPressed: () => context.playgroundCubit.open(
                title: title,
                code: exercise.starter,
                runtime: exercise.runtime,
              ),
              icon: const Icon(Icons.edit),
              label: Text(context.t?.solveExercise ?? 'SOLVE_EXERCISE'),
            ),
            TextButton(
              onPressed: () => context.playgroundCubit.open(
                title: solution,
                code: exercise.solution,
                runtime: exercise.runtime,
              ),
              child: Text(context.t?.showSolution ?? 'SHOW_SOLUTION'),
            ),
          ],
        ),
      ],
    );
  }
}
