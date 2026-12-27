import 'package:flutter/painting.dart';
import 'package:flutter_study/misc/constants.dart';

const _keywords = [
  'abstract', 'as', 'assert', 'async', 'await', 'base', 'bool', 'break', //
  'case', 'catch', 'class', 'const', 'continue', 'covariant', 'default',
  'deferred', 'do', 'double', 'dynamic', 'else', 'enum', 'export', 'extends',
  'extension', 'external', 'factory', 'false', 'final', 'finally', 'for',
  'get', 'if', 'implements', 'import', 'in', 'int', 'interface', 'is', 'late',
  'library', 'mixin', 'new', 'null', 'num', 'on', 'operator', 'part',
  'required', 'rethrow', 'return', 'sealed', 'set', 'static', 'super',
  'switch', 'sync', 'this', 'throw', 'true', 'try', 'typedef', 'var', 'void',
  'when', 'while', 'with', 'yield',
];

/// Named groups in order of precedence: a keyword in a comment is a comment.
final RegExp _tokens = RegExp(
  r'(?<comment>//[^\n]*|/\*[\s\S]*?\*/)'
  "|(?<string>r?'''[\\s\\S]*?'''|r?\"\"\"[\\s\\S]*?\"\"\""
  r"|r'[^'\n]*'|'(?:\\.|[^'\\\n])*'"
  r'|r"[^"\n]*"|"(?:\\.|[^"\\\n])*")'
  r'|(?<annotation>@[A-Za-z_]\w*)'
  r'|(?<number>\b(?:0x[\da-fA-F_]+|\d[\d_]*(?:\.\d[\d_]*)?(?:e[+-]?\d+)?)\b)'
  '|(?<keyword>\\b(?:${_keywords.join('|')})\\b)'
  r'|(?<type>\b_?[A-Z]\w*\b)',
);

const Map<String, Color> _colors = {
  'comment': CodeColors.comment,
  'string': CodeColors.string,
  'annotation': CodeColors.annotation,
  'number': CodeColors.number,
  'keyword': CodeColors.keyword,
  'type': CodeColors.type,
};

/// Colours Dart code.
///
/// shortcut: a tokenizer, not a parser (an interpolation is all string), move
/// to a highlighting package if other languages need colours too.
List<TextSpan> highlightDart(String code) {
  final spans = <TextSpan>[];
  var index = 0;
  for (final match in _tokens.allMatches(code)) {
    if (match.start > index) {
      spans.add(TextSpan(text: code.substring(index, match.start)));
    }
    final group = _colors.keys.firstWhere(
      (name) => match.namedGroup(name) != null,
    );
    spans.add(
      TextSpan(
        text: match.group(0),
        style: TextStyle(color: _colors[group]),
      ),
    );
    index = match.end;
  }
  if (index < code.length) spans.add(TextSpan(text: code.substring(index)));
  return spans;
}
