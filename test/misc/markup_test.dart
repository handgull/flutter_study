import 'package:flutter/painting.dart';
import 'package:flutter_study/misc/markup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const code = TextStyle(fontFamily: 'mono');

  TextSpan parse(String text) =>
      TextSpan(children: parseMarkup(text, codeStyle: code));

  test('[parseMarkup] styles code and bold, and code inside bold', () {
    final spans = parseMarkup('a `b` **c `d`** e', codeStyle: code);

    expect(parse('a `b` **c `d`** e').toPlainText(), 'a b c d e');
    expect((spans[1] as TextSpan).style, code);
    final bold = spans[3] as TextSpan;
    expect(bold.style?.fontWeight, FontWeight.bold);
    expect((bold.children!.last as TextSpan).style, code);
  });

  test('[parseMarkup] leaves alone what is not markup', () {
    for (final text in ['', '2 ** 3', 'List<int>', '`aperto', 'a * b * c']) {
      expect(parse(text).toPlainText(), text);
    }
    expect(parse('`a ** b ** c`').toPlainText(), 'a ** b ** c');
  });
}
