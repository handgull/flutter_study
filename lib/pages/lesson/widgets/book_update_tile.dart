import 'dart:async';

import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/book_update/book_update.dart';
import 'package:flutter_study/models/enums/update_kind.dart';
import 'package:flutter_study/widgets/badge_label.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// What the book says differently, with the page that proves it.
class BookUpdateTile extends StatelessWidget {
  const BookUpdateTile({required this.update, super.key});

  final BookUpdate update;

  @override
  Widget build(BuildContext context) {
    final navy = context.theme.colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: K.contentPaddingXs,
      children: [
        Wrap(
          spacing: K.contentPadding,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            switch (update.kind) {
              UpdateKind.added => BadgeLabel(
                label: context.t?.updateAdded ?? 'UPDATE_ADDED',
                color: SystemColors.success,
                foreground: navy,
              ),
              UpdateKind.changed => BadgeLabel(
                label: context.t?.updateChanged ?? 'UPDATE_CHANGED',
                color: navy,
              ),
              UpdateKind.deprecated => BadgeLabel(
                label: context.t?.updateDeprecated ?? 'UPDATE_DEPRECATED',
                color: SystemColors.orange,
                foreground: navy,
              ),
              UpdateKind.removed => BadgeLabel(
                label: context.t?.updateRemoved ?? 'UPDATE_REMOVED',
                color: SystemColors.red,
              ),
            },
            Text(update.since, style: context.theme.textTheme.bodyMedium.bold),
            TextButton(
              onPressed: () => unawaited(launchUrl(Uri.parse(update.url))),
              child: Text(context.t?.source ?? 'SOURCE'),
            ),
          ],
        ),
        LessonText(update.text, style: context.theme.textTheme.bodyMedium),
      ],
    );
  }
}
