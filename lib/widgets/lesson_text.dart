import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/misc/markup.dart';
import 'package:material_ui/material_ui.dart';

/// A line of a lesson, with its `code` and **bold**.
class LessonText extends StatelessWidget {
  const LessonText(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = this.style ?? context.theme.textTheme.bodyLarge;
    return Text.rich(
      TextSpan(
        children: parseMarkup(
          text,
          codeStyle: TextStyle(
            fontFamily: K.codeFont,
            fontSize: (style?.fontSize ?? 17) * 0.9,
            backgroundColor: CodeColors.background,
          ),
        ),
      ),
      style: style,
    );
  }
}

/// Paragraphs and "- " lists.
class LessonParagraphs extends StatelessWidget {
  const LessonParagraphs(this.text, {super.key});

  static const _bullet = '- ';

  final String text;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: K.pagesPadding,
    children: [
      for (final paragraph in text.split('\n\n'))
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: K.contentPadding,
          children: [
            for (final line in paragraph.split('\n'))
              if (line.startsWith(_bullet))
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: K.pagesPadding,
                  children: [
                    const LessonText('•'),
                    Expanded(child: LessonText(line.substring(_bullet.length))),
                  ],
                )
              else
                LessonText(line),
          ],
        ),
    ],
  );
}
