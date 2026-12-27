part of 'dependency_injector.dart';

final List<RepositoryProvider<dynamic>> _repositories = [
  RepositoryProvider<ContentRepository>(
    create: (context) => ContentRepositoryImpl(
      logger: context.read(),
      contentService: context.read(),
    ),
  ),
  RepositoryProvider<ProgressRepository>(
    create: (context) => ProgressRepositoryImpl(
      logger: context.read(),
      persistenceService: context.read(),
    ),
  ),
];
