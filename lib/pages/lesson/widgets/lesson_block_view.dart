import 'package:flutter_study/cubits/playground/playground_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/models/lesson_block/lesson_block.dart';
import 'package:flutter_study/widgets/code_view.dart';
import 'package:flutter_study/widgets/expandable_card.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

class LessonBlockView extends StatelessWidget {
  const LessonBlockView({required this.block, super.key});

  final LessonBlock block;

  @override
  Widget build(BuildContext context) => switch (block) {
    TextBlock(:final text) => LessonParagraphs(text),
    NoteBlock(:final text) => _Note(text: text),
    DetailsBlock(:final title, :final text) => ExpandableCard(
      title: title,
      child: LessonParagraphs(text),
    ),
    CodeBlock(
      :final title,
      :final code,
      :final focus,
      :final language,
      :final runtime,
    ) =>
      CodeView(
        title: title,
        code: code,
        focus: focus,
        language: language,
        onTry: runtime == CodeRuntime.none
            ? null
            : () => context.playgroundCubit.open(
                title: title,
                code: code,
                runtime: runtime,
              ),
      ),
    TableBlock(:final headers, :final rows) => _Table(
      headers: headers,
      rows: rows,
    ),
  };
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(K.pagesPadding),
    decoration: BoxDecoration(
      color: SystemColors.yellow.withAlpha(45),
      borderRadius: BorderRadius.circular(K.borderRadius),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: K.pagesPadding,
      children: [
        const Icon(Icons.lightbulb_outline),
        Expanded(child: LessonText(text)),
      ],
    ),
  );
}

class _Table extends StatelessWidget {
  const _Table({required this.headers, required this.rows});

  final List<String> headers;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    final style = context.theme.textTheme.bodyMedium;
    return Table(
      border: TableBorder.all(
        color: context.theme.dividerColor.withAlpha(K.textDecorationAlpha),
      ),
      children: [
        TableRow(
          decoration: const BoxDecoration(color: CodeColors.background),
          children: [
            for (final header in headers) _Cell(header, style: style.bold),
          ],
        ),
        for (final row in rows)
          TableRow(
            children: [for (final cell in row) _Cell(cell, style: style)],
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell(this.text, {required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(K.contentPadding * 1.5),
    child: LessonText(text, style: style),
  );
}
