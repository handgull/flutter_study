import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/routers/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    CustomRoute<HomeRoute>(
      page: HomeRoute.page,
      path: '/',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<ChapterRoute>(
      page: ChapterRoute.page,
      path: '/chapter/:number',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<LessonRoute>(
      page: LessonRoute.page,
      path: '/lesson/:id',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<ReviewRoute>(
      page: ReviewRoute.page,
      path: '/review',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
  ];
}
