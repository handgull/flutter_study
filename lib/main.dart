import 'dart:async';
import 'dart:developer';

import 'package:flutter_study/di/dependency_injector.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/l10n/app_localizations.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/routers/app_router.dart';
import 'package:flutter_study/theme/theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(App(preferences: await SharedPreferences.getInstance()));
  }, (error, stack) => log('[ZonedGuarded]', error: error, stackTrace: stack));
}

class App extends StatefulWidget {
  const App({required this.preferences, super.key});

  final SharedPreferences preferences;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) => DependencyInjector(
    preferences: widget.preferences,
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.t?.appTitle ?? 'APP_TITLE',
      routeInformationParser: _appRouter.defaultRouteParser(),
      routerDelegate: _appRouter.delegate(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: K.languagesList,
      theme: LightTheme.make(),
    ),
  );
}
