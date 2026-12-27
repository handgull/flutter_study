import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({required this.icon, required this.text, super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(K.pagesPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: K.contentPadding,
        children: [
          Icon(icon, size: 48),
          Text(
            text,
            textAlign: TextAlign.center,
            style: context.theme.textTheme.bodyLarge,
          ),
        ],
      ),
    ),
  );
}
