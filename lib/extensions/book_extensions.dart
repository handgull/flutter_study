import 'package:flutter_study/models/book/book.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';

typedef IdentifiedQuestion = ({String id, QuizQuestion question});

extension LessonQuestions on Lesson {
  /// How the saved progress names the question of a step: never change it.
  String questionId(int step) => '$id#$step';

  List<IdentifiedQuestion> get questions => [
    for (final (index, step) in steps.indexed)
      if (step.question case final question?)
        (id: questionId(index), question: question),
  ];
}

extension LessonsProgress on List<Lesson> {
  int completedIn(StudyProgress progress) =>
      where((lesson) => progress.completedLessons.contains(lesson.id)).length;
}

extension BookSearch on Book {
  List<Chapter> get chapters => [for (final part in parts) ...part.chapters];

  List<Lesson> get lessons => [
    for (final chapter in chapters) ...chapter.lessons,
  ];

  Chapter? chapterOf(String lessonId) => chapters
      .where(
        (chapter) => chapter.lessons.any((lesson) => lesson.id == lessonId),
      )
      .firstOrNull;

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
