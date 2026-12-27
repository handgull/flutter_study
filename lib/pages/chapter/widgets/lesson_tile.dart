import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_study/widgets/badge_label.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

class LessonTile extends StatelessWidget {
  const LessonTile({required this.lesson, super.key});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final done = context.select<ProgressCubit, bool>(
      (cubit) => cubit.state.completedLessons.contains(lesson.id),
    );
    return ListTile(
      onTap: () => context.router.push(LessonRoute(id: lesson.id)),
      leading: Icon(
        done ? Icons.check_circle : Icons.circle_outlined,
        semanticLabel: done ? context.t?.lessonDone ?? 'LESSON_DONE' : null,
      ),
      title: LessonText(
        lesson.title,
        style: context.theme.textTheme.bodyLarge.bold,
      ),
      subtitle: LessonText(
        lesson.goal,
        style: context.theme.textTheme.bodyMedium,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: K.contentPadding,
        children: [
          if (lesson.updates.isNotEmpty)
            BadgeLabel(
              label: context.t?.updated ?? 'UPDATED',
              color: context.theme.colorScheme.primary,
            ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
