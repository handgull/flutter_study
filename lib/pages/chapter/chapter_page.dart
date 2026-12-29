import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/extensions/book_extensions.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/pages/chapter/widgets/lesson_tile.dart';
import 'package:flutter_study/widgets/book_builder.dart';
import 'package:flutter_study/widgets/card_page.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class ChapterPage extends StatelessWidget {
  const ChapterPage({@PathParam('number') required this.number, super.key});

  final int number;

  @override
  Widget build(BuildContext context) => BookBuilder(
    builder: (context, book) {
      final chapter = book.chapters
          .where((chapter) => chapter.number == number)
          .firstOrNull;
      return CardPage(
        title: chapter?.title ?? '',
        child: chapter == null
            ? null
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
      );
    },
  );
}
