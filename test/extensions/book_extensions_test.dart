import 'package:flutter_study/extensions/book_extensions.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/models/book_fixtures.dart';

void main() {
  final book = bookFixture;

  test('[lessonAfter] crosses the chapters and stops at the last', () {
    expect(book.lessonAfter('01-02')?.id, '02-01');
    expect(book.lessonAfter('02-02'), isNull);
    expect(book.lessonAfter('99-99'), isNull);
  });

  test('[nextIn] is the first lesson left, null once done', () {
    const some = StudyProgress(completedLessons: {'01-01', '02-01'});
    final all = StudyProgress(
      completedLessons: {for (final lesson in book.lessons) lesson.id},
    );

    expect(book.nextIn(some)?.id, '01-02');
    expect(book.nextIn(all), isNull);
  });

  test('[missedIn] finds the questions and ignores unknown ids', () {
    const progress = StudyProgress(
      missedQuestions: {'02-01#2', '01-01#0', '01-01#1', 'vecchia'},
    );

    expect(
      [for (final question in book.missedIn(progress)) question.id],
      ['01-01#0', '02-01#2'],
    );
  });

  test('[completedIn] counts the lessons given only', () {
    const progress = StudyProgress(completedLessons: {'01-01', '02-01'});
    expect(book.chapters.first.lessons.completedIn(progress), 1);
  });
}
