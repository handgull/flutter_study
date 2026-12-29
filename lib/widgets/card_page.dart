import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/widgets/app_back_button.dart';
import 'package:flutter_study/widgets/empty_state.dart';
import 'package:flutter_study/widgets/main_app_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Every page but the home: a bar that leads back, and a white sheet.
class CardPage extends StatelessWidget {
  const CardPage({
    required this.title,
    required this.child,
    this.leading = const AppBackButton(),
    super.key,
  });

  final String title;

  /// Null when the address leads to nothing.
  final Widget? child;
  final Widget leading;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: MainAppBar(leading: leading, title: title),
    body: Card(
      margin: EdgeInsets.zero,
      child: SafeArea(
        top: false,
        child:
            child ??
            EmptyState(
              icon: Icons.search_off,
              text: context.t?.notFound ?? 'NOT_FOUND',
            ),
      ),
    ),
  );
}
