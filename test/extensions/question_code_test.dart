import 'package:flutter_study/extensions/question_code.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:flutter_test/flutter_test.dart';

QuizQuestion _question(String right, [String? code]) => QuizQuestion(
  question: '?',
  options: ['sbagliata', right],
  answer: 1,
  explanation: '',
  code: code,
);

void main() {
  test('[filledCode] puts the right option in the gap', () {
    expect(_question('`final`', '___ x = 1;').filledCode, 'final x = 1;');
    expect(_question('`3`', 'print(3);').filledCode, 'print(3);');
    expect(_question('`3`').filledCode, isNull);
  });

  test('[expectedOutput] is the right option, when it is what is printed', () {
    const main = 'void main() => print(3);';
    expect(_question('`3`', main).expectedOutput, '3');
    expect(_question('Non compila', main).expectedOutput, isNull);
    expect(_question('`3` e `4`', main).expectedOutput, isNull);
    expect(_question('`3`', 'final x = 3;').expectedOutput, isNull);
    expect(
      _question('`3`', 'void main() => print(___);').expectedOutput,
      isNull,
    );
  });
}
