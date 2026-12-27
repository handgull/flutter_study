import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/enums/book_part.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/models/exercise/exercise.dart';
import 'package:flutter_study/models/lesson/lesson.dart';
import 'package:flutter_study/models/lesson_block/lesson_block.dart';
import 'package:flutter_study/models/lesson_step/lesson_step.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';

const exerciseFixture = Exercise(
  prompt: 'Somma i numeri.',
  runtime: CodeRuntime.dart,
  starter: 'void main() => throw UnimplementedError();',
  solution: 'void main() {}',
);

const codeFixture = 'void main() {\n  print(1);\n}';

QuizQuestion _question(String n, String id) => QuizQuestion(
  question: 'La $n di $id?',
  options: ['giusta $n', 'errata $n'],
  answer: 0,
  explanation: 'Spiegazione $n.',
);

Lesson lessonFixture(String id) => Lesson(
  id: id,
  title: 'Lezione $id',
  goal: 'Obiettivo $id',
  bookSections: const ['1.1'],
  bookPages: '1',
  steps: [
    LessonStep(
      title: 'Passo uno',
      blocks: const [
        LessonBlock.text(text: 'Un testo.'),
        LessonBlock.code(
          title: 'Un esempio',
          code: codeFixture,
          focus: '  print(1);',
          runtime: CodeRuntime.dart,
        ),
        LessonBlock.details(title: 'Per i curiosi', text: 'Un dettaglio.'),
      ],
      question: _question('prima', id),
    ),
    const LessonStep(
      title: 'Passo due',
      blocks: [LessonBlock.note(text: 'Una nota.')],
    ),
    LessonStep(
      title: 'Passo tre',
      blocks: const [],
      question: _question('seconda', id),
    ),
  ],
  takeaways: const ['In breve.'],
  exercise: exerciseFixture,
);

final List<Chapter> chaptersFixture = [
  for (final number in [1, 2])
    Chapter(
      number: number,
      title: 'Titolo $number',
      part: BookPart.dart,
      summary: 'Sommario di `codice` $number',
      lessons: [
        for (final n in [1, 2]) lessonFixture('0$number-0$n'),
      ],
    ),
];
