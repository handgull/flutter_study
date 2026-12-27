import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

/// A title that opens on what can wait.
class ExpandableCard extends StatelessWidget {
  const ExpandableCard({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      side: BorderSide(
        color: context.theme.dividerColor.withAlpha(K.textDecorationAlpha),
      ),
      borderRadius: BorderRadius.circular(K.borderRadius),
    );
    return ExpansionTile(
      shape: shape,
      collapsedShape: shape,
      tilePadding: const EdgeInsets.symmetric(horizontal: K.pagesPadding),
      childrenPadding: const EdgeInsets.fromLTRB(
        K.pagesPadding,
        0,
        K.pagesPadding,
        K.pagesPadding,
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: LessonText(title, style: context.theme.textTheme.bodyMedium.bold),
      children: [child],
    );
  }
}
