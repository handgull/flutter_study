import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/pages/lesson/widgets/book_update_tile.dart';
import 'package:flutter_study/pages/lesson/widgets/exercise_card.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_study/widgets/expandable_card.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

/// The summary, the exercise, the updates, and the way to the next lesson.
class LessonEnding extends StatelessWidget {
  const LessonEnding({required this.lesson, required this.next, super.key});

  final Lesson lesson;
  final Lesson? next;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: K.pagesPadding * 1.5,
    children: [
      _SectionTitle(context.t?.takeaways ?? 'TAKEAWAYS'),
      LessonParagraphs(
        [for (final line in lesson.takeaways) '- $line'].join('\n'),
      ),
      if (lesson.exercise case final exercise?) ...[
        _SectionTitle(context.t?.exercise ?? 'EXERCISE'),
        ExerciseCard(exercise: exercise),
      ],
      if (lesson.updates.isNotEmpty)
        ExpandableCard(
          title:
              context.t?.sinceTheBook(lesson.updates.length) ??
              'SINCE_THE_BOOK',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: K.pagesPadding,
            children: [
              for (final update in lesson.updates)
                BookUpdateTile(update: update),
            ],
          ),
        ),
      const Divider(),
      Text(
        context.t?.bookReference(
              lesson.bookSections.join(', '),
              lesson.bookPages,
            ) ??
            'BOOK_REFERENCE',
        style: context.theme.textTheme.bodySmall?.copyWith(
          color: context.mutedTextColor,
        ),
      ),
      if (next case final next?)
        ElevatedButton.icon(
          onPressed: () =>
              unawaited(context.router.replace(LessonRoute(id: next.id))),
          icon: const Icon(Icons.arrow_forward),
          label: Text(context.t?.nextLesson(next.title) ?? 'NEXT_LESSON'),
        ),
    ],
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(text, style: context.theme.textTheme.titleLarge.bold),
  );
}
