import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/book_part/book_part.dart';
import 'package:flutter_study/pages/home/widgets/chapter_card.dart';
import 'package:flutter_study/pages/home/widgets/progress_header.dart';
import 'package:flutter_study/widgets/book_builder.dart';
import 'package:flutter_study/widgets/main_app_bar.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => BookBuilder(
    builder: (context, book) => Scaffold(
      appBar: MainAppBar(title: book.title),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.all(K.pagesPadding),
          children: [
            ProgressHeader(book: book),
            for (final part in book.parts) _PartSection(part: part),
          ],
        ),
      ),
    ),
  );
}

class _PartSection extends StatelessWidget {
  const _PartSection({required this.part});

  static const double _minCardWidth = 380;
  static const int _maxColumns = 3;

  final BookPart part;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: K.pagesPadding),
        child: Text(
          part.title,
          style: context.theme.textTheme.titleLarge.bold?.copyWith(
            color: Colors.white,
          ),
        ),
      ),
      LayoutBuilder(
        builder: (context, constraints) {
          final columns = (constraints.maxWidth / _minCardWidth).floor().clamp(
            1,
            _maxColumns,
          );
          final width =
              (constraints.maxWidth - (columns - 1) * K.pagesPadding) / columns;
          return Wrap(
            spacing: K.pagesPadding,
            runSpacing: K.pagesPadding,
            children: [
              for (final chapter in part.chapters)
                SizedBox(
                  width: width,
                  child: ChapterCard(chapter: chapter),
                ),
            ],
          );
        },
      ),
    ],
  );
}
