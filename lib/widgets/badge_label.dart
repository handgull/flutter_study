import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

class BadgeLabel extends StatelessWidget {
  const BadgeLabel({
    required this.label,
    required this.color,
    this.foreground,
    super.key,
  });

  final String label;
  final Color color;

  /// White unless given: the light status colours need navy.
  final Color? foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: K.contentPadding * 1.5,
      vertical: 2,
    ),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(K.borderRadius),
    ),
    child: Text(
      label,
      style: context.theme.textTheme.bodySmall.bold?.copyWith(
        color: foreground ?? Colors.white,
      ),
    ),
  );
}
