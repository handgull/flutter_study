// A command line tool: its output is the console.
// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:flutter_study/extensions/question_code.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';

/// Checks the lessons, structure and code, against the installed Flutter:
///
/// ```sh
/// dart run tool/check_content.dart      # every chapter
/// dart run tool/check_content.dart 2 24 # only these
/// ```
///
/// - test/content/content_test.dart passes for the chapter;
/// - all the Dart code passes the analyzer, deprecations included;
/// - the `dart` code runs, the `flutter` one builds a frame without errors;
/// - an exercise's solution passes, and a `dart` starter fails;
/// - the code of a question does what the right option says: it prints it, it
///   compiles with it in the gap, or it does not compile at all.
Future<void> main(List<String> arguments) async {
  final root = Directory.fromUri(Platform.script.resolve('snippets/'));
  // shortcut: a book in one language, check them all when a second one comes.
  final content = Directory.fromUri(
    Platform.script.resolve('../lib/l10n/'),
  ).listSync().whereType<Directory>().single;
  final book =
      jsonDecode(File('${content.path}/book.json').readAsStringSync())
          as Map<String, dynamic>;
  final chapters = arguments.isEmpty
      ? [
          for (final part in book['parts'] as List)
            ...((part as Map<String, dynamic>)['chapters'] as List).cast<int>(),
        ]
      : arguments.map(int.parse).toList();

  if (!File('${root.path}.dart_tool/package_config.json').existsSync()) {
    await Process.run('flutter', ['pub', 'get'], workingDirectory: root.path);
  }

  var failures = 0;
  for (final number in chapters) {
    final id = number.toString().padLeft(2, '0');
    // Two checks at once on a machine, whoever starts them: each takes GBs.
    final lock = File(
      '${root.path}.dart_tool/check_${number % 2}.lock',
    ).openSync(mode: FileMode.write);
    await lock.lock(FileLock.blockingExclusive);
    final problems = await _check(root, content, id);
    await lock.close();
    failures += problems.length;
    print(problems.isEmpty ? 'ch$id: ok' : 'ch$id: ${problems.length} failed');
    problems.forEach(print);
  }
  exitCode = failures == 0 ? 0 : 1;
}

typedef _Snippet = ({
  String name,
  String code,
  String runtime,
  bool shouldFail,

  /// What it has to print, its lines split by ` / `.
  String? output,
});

Future<List<String>> _check(
  Directory root,
  Directory content,
  String id,
) async {
  final chapter =
      jsonDecode(File('${content.path}/chapter_$id.json').readAsStringSync())
          as Map<String, dynamic>;
  final snippets = _snippetsOf(chapter);
  final broken = _brokenQuestionsOf(chapter);
  _write('${root.path}lib/ch$id', {
    for (final snippet in snippets) snippet.name: snippet.code,
  });
  _write('${root.path}lib/ch${id}_broken', broken);

  final results = await Future.wait([
    _testStructure(id),
    _analyze(root, id),
    _analyzeBroken(root, id, broken.keys),
    _runDart(root, id, snippets.where((s) => s.runtime == 'dart').toList()),
    _pumpFlutter(
      root,
      id,
      snippets.where((s) => s.runtime == 'flutter').toList(),
    ),
  ]);
  return results.expand((problems) => problems).toList();
}

List<_Snippet> _snippetsOf(Map<String, dynamic> chapter) => [
  for (final lesson
      in (chapter['lessons'] as List).cast<Map<String, dynamic>>()) ...[
    for (final (index, block)
        in _stepsOf(lesson)
            .expand((step) => step['blocks'] as List)
            .cast<Map<String, dynamic>>()
            .indexed)
      if (block['type'] == 'code' && (block['language'] ?? 'dart') == 'dart')
        (
          name: '${_fileId(lesson)}_block$index',
          code: block['code'] as String,
          runtime: block['runtime'] as String? ?? 'none',
          shouldFail: false,
          output: null,
        ),
    for (final (:name, :question) in _codeQuestionsOf(lesson))
      if (!_isBroken(question))
        (
          name: name,
          code: question.expectedOutput == null
              ? '$_prelude${question.filledCode}'
              : question.code!,
          runtime: question.expectedOutput == null ? 'none' : 'dart',
          shouldFail: false,
          output: question.expectedOutput,
        ),
    if (lesson['exercise'] case final Map<String, dynamic> exercise) ...[
      (
        name: '${_fileId(lesson)}_solution',
        code: exercise['solution'] as String,
        runtime: exercise['runtime'] as String,
        shouldFail: false,
        output: null,
      ),
      (
        name: '${_fileId(lesson)}_starter',
        code: exercise['starter'] as String,
        // A Flutter starter is judged by eye: it only has to compile.
        runtime: exercise['runtime'] == 'dart' ? 'dart' : 'none',
        shouldFail: true,
        output: null,
      ),
    ],
  ],
];

/// The code of a question that does not import anything gets everything.
const _prelude = '''
// ignore_for_file: unused_import, unused_element, unused_local_variable
import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

''';

List<Map<String, dynamic>> _stepsOf(Map<String, dynamic> lesson) =>
    (lesson['steps'] as List).cast();

Iterable<({String name, QuizQuestion question})> _codeQuestionsOf(
  Map<String, dynamic> lesson,
) => [
  for (final (index, step) in _stepsOf(lesson).indexed)
    if (step['question'] case {'code': String _} && final question)
      (
        name: '${_fileId(lesson)}_question${index + 1}',
        question: QuizQuestion.fromJson(question as Map<String, dynamic>),
      ),
];

bool _isBroken(QuizQuestion question) =>
    question.options[question.answer].startsWith('Non compila');

Map<String, String> _brokenQuestionsOf(Map<String, dynamic> chapter) => {
  for (final lesson
      in (chapter['lessons'] as List).cast<Map<String, dynamic>>())
    for (final (:name, :question) in _codeQuestionsOf(lesson))
      if (_isBroken(question)) name: '$_prelude${question.code}',
};

void _write(String folder, Map<String, String> files) {
  final library = Directory(folder);
  if (library.existsSync()) library.deleteSync(recursive: true);
  library.createSync(recursive: true);
  for (final MapEntry(key: name, value: code) in files.entries) {
    File('$folder/$name.dart').writeAsStringSync(code);
  }
}

String _fileId(Map<String, dynamic> lesson) =>
    'l${(lesson['id'] as String).replaceAll('-', '_')}';

Future<List<String>> _testStructure(String id) async {
  final result = await Process.run('flutter', [
    'test',
    '--no-pub',
    '--reporter=failures-only',
    '--plain-name=[chapter $id]',
    'test/content/content_test.dart',
  ], workingDirectory: Directory.fromUri(Platform.script.resolve('..')).path);
  return result.exitCode == 0 ? const [] : ['${result.stdout}'];
}

Future<List<String>> _analyze(Directory root, String id) async {
  final result = await Process.run('dart', [
    'analyze',
    'lib/ch$id',
  ], workingDirectory: root.path);
  return result.exitCode == 0 ? const [] : ['${result.stdout}'];
}

/// Each has to have an error, or the question lies.
Future<List<String>> _analyzeBroken(
  Directory root,
  String id,
  Iterable<String> names,
) async {
  if (names.isEmpty) return const [];
  final result = await Process.run('dart', [
    'analyze',
    '--format=machine',
    'lib/ch${id}_broken',
  ], workingDirectory: root.path);
  final errors = '${result.stdout}'
      .split('\n')
      .where((line) => line.startsWith('ERROR'));
  return [
    for (final name in names)
      if (!errors.any((line) => line.contains('$name.dart')))
        '$name: the answer says it does not compile, but it does',
  ];
}

Future<List<String>> _runDart(
  Directory root,
  String id,
  List<_Snippet> snippets,
) async {
  final problems = <String>[];
  final queue = [...snippets];
  Future<void> work() async {
    while (queue.isNotEmpty) {
      final snippet = queue.removeLast();
      final result = await Process.run('timeout', [
        '20',
        'dart',
        '--enable-asserts',
        'lib/ch$id/${snippet.name}.dart',
      ], workingDirectory: root.path);
      final failed = result.exitCode != 0;
      final printed = '${result.stdout}'.trim().split('\n').join(' / ');
      if (failed == snippet.shouldFail &&
          (snippet.output ?? printed) == printed) {
        continue;
      }
      problems.add(
        snippet.shouldFail
            ? '${snippet.name}: passes before being solved'
            : failed
            ? '${snippet.name}: exit ${result.exitCode}\n${result.stderr}'
            : '${snippet.name}: prints "$printed", not "${snippet.output}"',
      );
    }
  }

  await Future.wait([work(), work(), work()]);
  return problems;
}

Future<List<String>> _pumpFlutter(
  Directory root,
  String id,
  List<_Snippet> snippets,
) async {
  if (snippets.isEmpty) return const [];
  final imports = [
    for (final snippet in snippets)
      '''
import 'package:snippets/ch$id/${snippet.name}.dart' as ${snippet.name};''',
  ];
  final tests = [
    for (final snippet in snippets)
      '''
  testWidgets('${snippet.name}', (tester) async {
    ${snippet.name}.main();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });''',
  ];
  final test = File('${root.path}test/ch${id}_test.dart')
    ..createSync(recursive: true)
    ..writeAsStringSync('''
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
${imports.join('\n')}

void main() {
${tests.join('\n')}
}
''');
  final result = await Process.run('flutter', [
    'test',
    '--no-pub',
    '--reporter=failures-only',
    test.path,
  ], workingDirectory: root.path);
  return result.exitCode == 0
      ? const []
      : ['${result.stdout}\n${result.stderr}'];
}
