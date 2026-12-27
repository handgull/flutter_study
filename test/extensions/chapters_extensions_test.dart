import 'package:flutter_study/extensions/chapters_extensions.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/models/chapter_fixtures.dart';

void main() {
  final chapters = chaptersFixture;

  test('[lessonAfter] crosses the chapters and stops at the last', () {
    expect(chapters.lessonAfter('01-02')?.id, '02-01');
    expect(chapters.lessonAfter('02-02'), isNull);
    expect(chapters.lessonAfter('99-99'), isNull);
  });

  test('[nextIn] is the first lesson left, null once done', () {
    const some = StudyProgress(completedLessons: {'01-01', '02-01'});
    final all = StudyProgress(
      completedLessons: {for (final lesson in chapters.lessons) lesson.id},
    );

    expect(chapters.nextIn(some)?.id, '01-02');
    expect(chapters.nextIn(all), isNull);
  });

  test('[missedIn] finds the questions and ignores unknown ids', () {
    const progress = StudyProgress(
      missedQuestions: {'02-01#2', '01-01#0', '01-01#1', 'vecchia'},
    );

    expect(
      [for (final question in chapters.missedIn(progress)) question.id],
      ['01-01#0', '02-01#2'],
    );
  });

  test('[completedIn] counts the lessons of the chapter only', () {
    const progress = StudyProgress(completedLessons: {'01-01', '02-01'});
    expect(chapters.first.completedIn(progress), 1);
  });
}
