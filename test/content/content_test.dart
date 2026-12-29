import 'dart:convert';
import 'dart:io';

import 'package:flutter_study/extensions/question_code.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/models/lesson_block/lesson_block.dart';
import 'package:flutter_test/flutter_test.dart';

import '../utils/content.dart';

/// What the playground can import: DartPad resolves no other package for the
/// code an embedding page hands it.
final _playgroundImport = RegExp(
  '^(dart:(async|collection|convert|core|developer|math|typed_data|ui)|'
  r'package:(flutter|material_ui|cupertino_ui)/.*)$',
);
final _import = RegExp(
  r'''^\s*(?:import|export)\s+['"]([^'"]+)''',
  multiLine: true,
);

int _words(String text) => text.split(RegExp(r'\s+')).length;

int _lines(String code) => code.trimRight().split('\n').length;

/// The book's index: what the lessons have to cover.
final Map<int, Map<dynamic, dynamic>> _index =
    (jsonDecode(File('test/fixtures/data/book_index.json').readAsStringSync())
            as Map<String, dynamic>)
        .map((key, value) => MapEntry(int.parse(key), value as Map));

void main() {
  test('[book] lists each of its files once, in order', () {
    expect(chapterNumbers, [
      for (var number = 1; number <= _index.length; number++) number,
    ]);
    expect(
      {for (final file in contentFolder.listSync()) file.uri.pathSegments.last},
      {
        'book.json',
        for (final number in chapterNumbers) '${chapterFile(number)}.json',
      },
    );
  });

  for (final number in chapterNumbers) {
    final id = number.toString().padLeft(2, '0');

    group('[chapter $id]', () {
      late Chapter chapter;

      setUpAll(
        () => chapter = Chapter.fromJson(readContent(chapterFile(number))),
      );

      test('covers every entry of the book index, and only those', () {
        final covered = {
          for (final lesson in chapter.lessons) ...lesson.bookSections,
        };
        expect(covered, _index[number]!.keys.toSet());
      });

      test('numbers its lessons in order', () {
        expect(chapter.number, number);
        expect(
          [for (final lesson in chapter.lessons) lesson.id],
          [
            for (var i = 1; i <= chapter.lessons.length; i++)
              '$id-${i.toString().padLeft(2, '0')}',
          ],
        );
      });

      test('asks questions with one valid, not always first, answer', () {
        final questions = [
          for (final lesson in chapter.lessons)
            for (final step in lesson.steps) ?step.question,
        ];
        for (final question in questions) {
          final reason = question.question;
          expect(question.options.length, inInclusiveRange(2, 4));
          expect(question.options.toSet().length, question.options.length);
          expect(
            question.answer,
            inInclusiveRange(0, question.options.length - 1),
            reason: reason,
          );
          final code = question.code;
          if (code == null) continue;
          expect(_lines(code), lessThanOrEqualTo(14), reason: reason);
          final gaps = QuestionCode.gap.allMatches(code).length;
          expect(gaps, lessThanOrEqualTo(1), reason: reason);
          if (gaps == 1) {
            expect(question.filledCode, isNot(code), reason: reason);
          }
        }
        expect(
          {for (final question in questions) question.answer}.length,
          greaterThan(1),
        );
      });

      test('goes on in small steps', () {
        for (final lesson in chapter.lessons) {
          expect(lesson.takeaways.length, inInclusiveRange(2, 4));
          expect(
            lesson.steps.length,
            inInclusiveRange(3, 8),
            reason: lesson.id,
          );
          expect(lesson.steps.last.question, isNotNull, reason: lesson.id);
          for (final (index, step) in lesson.steps.indexed) {
            final reason = '${lesson.id}, step ${index + 1}: ${step.title}';
            expect(_words(step.title), lessThanOrEqualTo(8), reason: reason);
            if (index > 0 && step.question == null) {
              expect(
                lesson.steps[index - 1].question,
                isNotNull,
                reason: '$reason\ntwo steps in a row ask nothing',
              );
            }
            final words = [
              for (final block in step.blocks)
                switch (block) {
                  TextBlock(:final text) ||
                  NoteBlock(:final text) => _words(text),
                  _ => 0,
                },
            ].fold(0, (sum, words) => sum + words);
            expect(words, lessThanOrEqualTo(65), reason: reason);
            expect(
              step.blocks.where(
                (block) => block is CodeBlock || block is TableBlock,
              ),
              hasLength(lessThanOrEqualTo(1)),
              reason: '$reason\none code or one table',
            );
            for (final block in step.blocks) {
              switch (block) {
                case DetailsBlock(:final text):
                  expect(_words(text), lessThanOrEqualTo(110), reason: reason);
                case CodeBlock(:final code, :final focus):
                  expect(
                    _lines(focus ?? code),
                    lessThanOrEqualTo(16),
                    reason: '$reason\nneeds a (shorter) focus',
                  );
                  if (focus != null) {
                    expect(
                      '\n$code\n',
                      contains('\n${focus.trimRight()}\n'),
                      reason: '$reason\nfocus is not in the code',
                    );
                  }
                default:
              }
            }
          }
        }
      });

      test('has something to run or solve', () {
        expect(
          chapter.lessons.where((lesson) => lesson.exercise != null),
          isNotEmpty,
        );
      });

      test('cites an https source for each update', () {
        for (final lesson in chapter.lessons) {
          for (final update in lesson.updates) {
            expect(Uri.parse(update.url).scheme, 'https', reason: lesson.id);
          }
        }
      });

      test('keeps in the playground only what it can run', () {
        for (final lesson in chapter.lessons) {
          final runnable = [
            for (final block in lesson.steps.expand((step) => step.blocks))
              if (block is CodeBlock && block.runtime != CodeRuntime.none)
                block.code,
            for (final step in lesson.steps)
              if (step.question?.expectedOutput != null) ?step.question?.code,
            ?lesson.exercise?.starter,
            ?lesson.exercise?.solution,
          ];
          for (final code in runnable) {
            for (final match in _import.allMatches(code)) {
              expect(
                match.group(1),
                matches(_playgroundImport),
                reason: lesson.id,
              );
            }
          }
        }
      });

      test('lays its tables out in full rows', () {
        for (final lesson in chapter.lessons) {
          final blocks = lesson.steps.expand((step) => step.blocks);
          for (final table in blocks.whereType<TableBlock>()) {
            expect(table.rows.length, lessThanOrEqualTo(8), reason: lesson.id);
            for (final row in table.rows) {
              expect(row.length, table.headers.length, reason: lesson.id);
            }
          }
        }
      });
    });
  }
}
