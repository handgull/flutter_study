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
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

class ChapterCard extends StatelessWidget {
  const ChapterCard({required this.chapter, super.key});

  final Chapter chapter;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(K.borderRadius),
    ),
    child: InkWell(
      onTap: () => context.router.push(ChapterRoute(number: chapter.number)),
      child: Padding(
        padding: const EdgeInsets.all(K.pagesPadding * 1.25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: K.contentPadding,
          children: [
            Text(
              chapter.number == K.appendixNumber
                  ? context.t?.appendix ?? 'APPENDIX'
                  : context.t?.chapterNumber(chapter.number) ??
                        'CHAPTER_NUMBER',
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: context.mutedTextColor,
              ),
            ),
            Text(
              chapter.title,
              style: context.theme.textTheme.titleMedium.bold,
            ),
            LessonText(
              chapter.summary,
              style: context.theme.textTheme.bodyMedium,
            ),
            BlocBuilder<ProgressCubit, StudyProgress>(
              builder: (context, progress) {
                final done = chapter.completedIn(progress);
                final total = chapter.lessons.length;
                return Row(
                  spacing: K.pagesPadding,
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(value: done / total),
                    ),
                    Text('$done/$total'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}
