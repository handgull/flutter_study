import 'dart:convert';
import 'dart:io';

/// The folder of the book: `lib/l10n/it`.
///
/// shortcut: a book in one language, check them all when a second one comes.
final Directory contentFolder = Directory(
  'lib/l10n',
).listSync().whereType<Directory>().single;

Map<String, dynamic> readContent(String name) =>
    jsonDecode(File('${contentFolder.path}/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// The numbers of the chapters, as `book.json` lists them.
final List<int> chapterNumbers = [
  for (final part in readContent('book')['parts'] as List)
    ...((part as Map<String, dynamic>)['chapters'] as List).cast<int>(),
];

String chapterFile(int number) => 'chapter_${'$number'.padLeft(2, '0')}';
