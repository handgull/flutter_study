import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/pages/lesson/widgets/book_update_tile.dart';
import 'package:flutter_study/pages/lesson/widgets/exercise_card.dart';
import 'package:flutter_study/pages/lesson/widgets/lesson_step_view.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_study/widgets/expandable_card.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

/// A lesson one step at a time: the next opens under the one just done, and
/// the summary, the exercise and the updates come after the last. Getting there
/// with every question answered, right or wrong, completes the lesson. A
/// completed one is open from the start.
class LessonContent extends StatefulWidget {
  const LessonContent({required this.lesson, required this.next, super.key});

  final Lesson lesson;
  final Lesson? next;

  @override
  State<LessonContent> createState() => _LessonContentState();
}

class _LessonContentState extends State<LessonContent> {
  late final List<GlobalKey> _keys = [
    for (final _ in widget.lesson.steps) GlobalKey(),
  ];
  late bool _done = context.progressCubit.state.completedLessons.contains(
    widget.lesson.id,
  );
  late int _open = _done ? _keys.length : 1;
  final _answered = <int>{};

  /// Whether nothing holds back what comes after the last open step.
  bool get _ready =>
      _answered.contains(_open - 1) ||
      widget.lesson.steps[_open - 1].question == null;

  void _onAnswered(int step, {required bool correct}) {
    unawaited(
      context.progressCubit.answer(
        '${widget.lesson.id}#$step',
        correct: correct,
      ),
    );
    setState(() => _answered.add(step));
    _completeAtTheEnd();
  }

  void _openNext() {
    setState(() => _open++);
    _completeAtTheEnd();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_keys[_open - 1].currentContext?.scrollIntoView());
    });
  }

  void _completeAtTheEnd() {
    if (_done || _open < _keys.length || !_ready) return;
    setState(() => _done = true);
    unawaited(context.progressCubit.completeLesson(widget.lesson.id));
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final steps = lesson.steps;
    return Column(
      children: [
        LinearProgressIndicator(
          value: _done ? 1 : (_open - 1) / steps.length,
          semanticsLabel: context.t?.lessonProgress ?? 'LESSON_PROGRESS',
        ),
        Expanded(
          child: SelectionArea(
            // Not a lazy list: scrolling away must not forget the answers.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(K.pagesPadding * 2),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: K.readingWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: K.pagesPadding * 2.5,
                    children: [
                      _Heading(lesson: lesson),
                      for (final (index, step) in steps.take(_open).indexed)
                        LessonStepView(
                          key: _keys[index],
                          step: step,
                          onAnswered: (correct) =>
                              _onAnswered(index, correct: correct),
                        ),
                      if (_done) _Ending(lesson: lesson, next: widget.next),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_open < steps.length)
          _Continue(
            label: context.t?.stepsLeft(steps.length - _open) ?? 'STEPS_LEFT',
            onPressed: _ready ? _openNext : null,
          ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: K.pagesPadding,
    children: [
      LessonText(
        lesson.title,
        style: context.theme.textTheme.headlineMedium.bold,
      ),
      LessonText(
        lesson.goal,
        style: context.theme.textTheme.titleMedium?.copyWith(
          color: context.mutedTextColor,
        ),
      ),
    ],
  );
}

/// Always at hand, under the lesson.
class _Continue extends StatelessWidget {
  const _Continue({required this.label, required this.onPressed});

  final String label;

  /// Null until the question of the step is answered.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: context.theme.dividerColor)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: K.pagesPadding * 2,
        vertical: K.pagesPadding,
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: K.readingWidth),
          child: Row(
            spacing: K.pagesPadding,
            children: [
              ElevatedButton.icon(
                onPressed: onPressed,
                icon: const Icon(Icons.arrow_downward),
                label: Text(context.t?.continueLesson ?? 'CONTINUE_LESSON'),
              ),
              Expanded(
                child: Text(
                  onPressed == null
                      ? context.t?.answerToContinue ?? 'ANSWER_TO_CONTINUE'
                      : label,
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.mutedTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Ending extends StatelessWidget {
  const _Ending({required this.lesson, required this.next});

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
