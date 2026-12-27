import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/chapters/chapters_cubit.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/l10n/app_localizations.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/routers/app_router.dart';
import 'package:flutter_study/theme/theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'mocks.dart';

/// The pixel ratio is pinned to 1, so [size] is the one the widgets see.
void resizeTestView(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Pumps the app at [route], over [chapters] and what was studied so far.
Future<ProgressCubit> pumpApp(
  WidgetTester tester, {
  required PageRouteInfo<dynamic> route,
  required List<Chapter> chapters,
  StudyProgress progress = const StudyProgress(),
}) async {
  registerFallbackValue(const StudyProgress());
  final contentRepository = MockContentRepository();
  when(contentRepository.fetchAll).thenAnswer((_) async => chapters);
  final progressRepository = MockProgressRepository();
  when(() => progressRepository.progress).thenReturn(progress);
  when(() => progressRepository.save(any())).thenAnswer((_) async {});

  final chaptersCubit = ChaptersCubit(contentRepository: contentRepository);
  final progressCubit = ProgressCubit(progressRepository: progressRepository);
  final router = AppRouter();
  await chaptersCubit.load();
  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: chaptersCubit),
        BlocProvider.value(value: progressCubit),
      ],
      child: MaterialApp.router(
        routeInformationParser: router.defaultRouteParser(),
        routerDelegate: router.delegate(
          deepLinkBuilder: (_) => DeepLink([route]),
        ),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: LightTheme.make(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return progressCubit;
}
