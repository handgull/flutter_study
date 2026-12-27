import 'package:flutter/painting.dart';
import 'package:flutter_study/misc/code_highlighter.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Color? colorOf(String code, String token) =>
      highlightDart(code).firstWhere((span) => span.text == token).style?.color;

  test('[highlightDart] colours each kind of token', () {
    const code = "@override final Foo x = f(1.5, 'final'); // final";

    expect(colorOf(code, '@override'), CodeColors.annotation);
    expect(colorOf(code, 'final'), CodeColors.keyword);
    expect(colorOf(code, 'Foo'), CodeColors.type);
    expect(colorOf(code, '1.5'), CodeColors.number);
    expect(colorOf(code, "'final'"), CodeColors.string);
    expect(colorOf(code, '// final'), CodeColors.comment);
  });

  test('[highlightDart] never loses a character', () {
    for (final code in [
      '',
      "'non chiusa",
      "r'\\' + 'it\\'s' + \"\"\"a\n'b' // c\"\"\"",
      "'http://x.it' /* a\n b */ 0xFF 1_000 finalize",
    ]) {
      expect(TextSpan(children: highlightDart(code)).toPlainText(), code);
    }
  });
}
