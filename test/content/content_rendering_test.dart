import 'dart:convert';
import 'dart:io';

import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/test_app.dart';

/// Every real lesson, laid out on a desktop and on a phone: an overflow or a
/// block that cannot be drawn fails here.
void main() {
  final files =
      Directory('assets/content').listSync().whereType<File>().toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  for (final file in files) {
    final chapter = Chapter.fromJson(
      jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    );
    for (final size in const [Size(1400, 900), Size(390, 840)]) {
      testWidgets('[chapter ${chapter.number}] fits ${size.width}', (
        tester,
      ) async {
        resizeTestView(tester, size);
        await pumpApp(
          tester,
          route: ChapterRoute(number: chapter.number),
          chapters: [chapter],
        );
        for (final lesson in chapter.lessons) {
          await pumpApp(
            tester,
            route: LessonRoute(id: lesson.id),
            chapters: [chapter],
            // Completed: every step is open.
            progress: StudyProgress(completedLessons: {lesson.id}),
          );
          for (final tile
              in tester.widgetList(find.byType(ExpansionTile)).toList()) {
            await tester.ensureVisible(find.byWidget(tile));
            await tester.tap(find.byWidget(tile));
            await tester.pumpAndSettle();
          }
          expect(tester.takeException(), isNull, reason: lesson.id);
        }
      });
    }
  }
}
