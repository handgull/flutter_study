import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:material_ui/material_ui.dart';

/// [AppBar]'s implied back arrow hides when nothing can pop (web refresh,
/// deep link, `replace`): this one stays and falls back to [fallback].
class AppBackButton extends StatelessWidget {
  const AppBackButton({this.fallback = const HomeRoute(), super.key});

  final PageRouteInfo<dynamic> fallback;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () {
      final router = context.router;
      if (router.canPop()) {
        router.pop();
      } else {
        unawaited(router.replace(fallback));
      }
    },
    icon: const Icon(Icons.arrow_back),
    tooltip: context.t?.back ?? 'BACK',
  );
}
