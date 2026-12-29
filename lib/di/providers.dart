part of 'dependency_injector.dart';

final List<SingleChildWidget> _providers = [
  Provider<Talker>(
    // This is a false positive, defaults to true
    // ignore: avoid_redundant_argument_values
    create: (context) => Talker(settings: TalkerSettings(enabled: kDebugMode)),
  ),
  Provider<PersistenceService>(
    create: (context) => PersistenceServiceImpl(context.read()),
  ),
  Provider<ContentService>(
    create: (context) => ContentServiceImpl(
      bundle: rootBundle,
      // The language MaterialApp picks for its own texts.
      language: basicLocaleListResolution(
        WidgetsBinding.instance.platformDispatcher.locales,
        K.languagesList,
      ).languageCode,
    ),
  ),
];
