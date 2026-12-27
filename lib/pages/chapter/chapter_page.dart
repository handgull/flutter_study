import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/pages/chapter/widgets/lesson_tile.dart';
import 'package:flutter_study/widgets/app_back_button.dart';
import 'package:flutter_study/widgets/chapters_builder.dart';
import 'package:flutter_study/widgets/empty_state.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:flutter_study/widgets/main_app_bar.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class ChapterPage extends StatelessWidget {
  const ChapterPage({@PathParam('number') required this.number, super.key});

  final int number;

  @override
  Widget build(BuildContext context) => ChaptersBuilder(
    builder: (context, chapters) {
      final chapter = chapters
          .where((chapter) => chapter.number == number)
          .firstOrNull;
      return Scaffold(
        appBar: MainAppBar(
          leading: const AppBackButton(),
          title: chapter?.title ?? '',
        ),
        body: Card(
          margin: EdgeInsets.zero,
          child: SafeArea(
            top: false,
            child: chapter == null
                ? EmptyState(
                    icon: Icons.search_off,
                    text: context.t?.notFound ?? 'NOT_FOUND',
                  )
                : ListView(
                    padding: const EdgeInsets.all(K.pagesPadding),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(K.pagesPadding),
                        child: LessonText(chapter.summary),
                      ),
                      for (final lesson in chapter.lessons)
                        LessonTile(lesson: lesson),
                    ],
                  ),
          ),
        ),
      );
    },
  );
}
