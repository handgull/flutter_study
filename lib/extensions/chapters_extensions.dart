import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';

typedef IdentifiedQuestion = ({String id, QuizQuestion question});

extension LessonQuestions on Lesson {
  List<IdentifiedQuestion> get questions => [
    for (final (index, step) in steps.indexed)
      if (step.question case final question?)
        (id: '$id#$index', question: question),
  ];
}

extension ChapterProgress on Chapter {
  int completedIn(StudyProgress progress) => lessons
      .where((lesson) => progress.completedLessons.contains(lesson.id))
      .length;
}

extension ChaptersSearch on List<Chapter> {
  List<Lesson> get lessons => [for (final chapter in this) ...chapter.lessons];

  Chapter? chapterOf(String lessonId) => where(
    (chapter) => chapter.lessons.any((lesson) => lesson.id == lessonId),
  ).firstOrNull;

  Lesson? lessonAfter(String lessonId) =>
      lessons.skipWhile((lesson) => lesson.id != lessonId).skip(1).firstOrNull;

  /// Where to pick the study up again; null once everything is done.
  Lesson? nextIn(StudyProgress progress) => lessons
      .where((lesson) => !progress.completedLessons.contains(lesson.id))
      .firstOrNull;

  /// An id left behind by a question since removed is ignored.
  List<IdentifiedQuestion> missedIn(StudyProgress progress) => [
    for (final lesson in lessons)
      for (final question in lesson.questions)
        if (progress.missedQuestions.contains(question.id)) question,
  ];
}
