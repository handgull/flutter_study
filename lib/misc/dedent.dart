import 'dart:convert';
import 'dart:math';

/// Moves the code left until its outermost line touches the margin.
String dedent(String code) {
  final lines = const LineSplitter().convert(code);
  final margins = [
    for (final line in lines)
      if (line.trim().isNotEmpty) line.length - line.trimLeft().length,
  ];
  if (margins.isEmpty) return code;
  final margin = margins.reduce(min);
  return [
    for (final line in lines) line.substring(min(margin, line.length)),
  ].join('\n');
}
