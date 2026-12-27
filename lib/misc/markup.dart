import 'package:flutter/painting.dart';

final RegExp _markup = RegExp('`([^`]+)`|[*]{2}(.+?)[*]{2}');

/// Turns the `` `code` `` and `**bold**` of the lessons into spans. A lone
/// marker (`a ** b`) stays as it is.
List<InlineSpan> parseMarkup(String text, {required TextStyle codeStyle}) {
  final spans = <InlineSpan>[];
  var index = 0;
  for (final match in _markup.allMatches(text)) {
    if (match.start > index) {
      spans.add(TextSpan(text: text.substring(index, match.start)));
    }
    spans.add(switch (match.group(1)) {
      final code? => TextSpan(text: code, style: codeStyle),
      null => TextSpan(
        style: const TextStyle(fontWeight: FontWeight.bold),
        children: parseMarkup(match.group(2)!, codeStyle: codeStyle),
      ),
    });
    index = match.end;
  }
  if (index < text.length) spans.add(TextSpan(text: text.substring(index)));
  return spans;
}
