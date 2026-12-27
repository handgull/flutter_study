import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({required this.title, this.leading, super.key});

  final Widget? leading;
  final String title;

  @override
  Widget build(BuildContext context) => AppBar(
    leading: leading,
    title: Text(
      title,
      style: context.theme.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: context.theme.appBarTheme.titleTextStyle?.color,
      ),
    ),
    centerTitle: true,
  );

  @override
  Size get preferredSize => const Size.fromHeight(K.tabletToolbarHeight);
}
