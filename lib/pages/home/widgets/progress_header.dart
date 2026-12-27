import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/extensions/chapters_extensions.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:material_ui/material_ui.dart';

/// How far the study is, and the two ways on: the next lesson, the review.
class ProgressHeader extends StatelessWidget {
  const ProgressHeader({required this.chapters, super.key});

  final List<Chapter> chapters;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ProgressCubit, StudyProgress>(
        builder: (context, progress) {
          final total = chapters.lessons.length;
          final done = chapters.fold(
            0,
            (sum, chapter) => sum + chapter.completedIn(progress),
          );
          final next = chapters.nextIn(progress);
          final missed = chapters.missedIn(progress).length;

          return Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(K.pagesPadding * 1.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: K.pagesPadding,
                children: [
                  Text(
                    context.t?.lessonsDone(done, total) ?? 'LESSONS_DONE',
                    style: context.theme.textTheme.titleLarge.bold,
                  ),
                  LinearProgressIndicator(
                    value: total == 0 ? 0 : done / total,
                    minHeight: 8,
                  ),
                  Text(context.t?.appIntro ?? 'APP_INTRO'),
                  Wrap(
                    spacing: K.pagesPadding,
                    runSpacing: K.contentPadding,
                    children: [
                      if (next != null)
                        ElevatedButton.icon(
                          onPressed: () =>
                              context.router.push(LessonRoute(id: next.id)),
                          icon: const Icon(Icons.play_arrow),
                          label: Text(
                            context.t?.nextLesson(next.title) ?? 'NEXT_LESSON',
                          ),
                        ),
                      if (missed > 0)
                        ElevatedButton.icon(
                          onPressed: () =>
                              context.router.push(const ReviewRoute()),
                          icon: const Icon(Icons.replay),
                          label: Text(
                            context.t?.reviewMissed(missed) ?? 'REVIEW_MISSED',
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
}
