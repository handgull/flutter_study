import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:flutter_study/widgets/quiz_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pumpCard(
    WidgetTester tester,
    QuizQuestion question, {
    void Function(String code)? onTry,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: QuizCard(question: question, onAnswered: (_) {}, onTry: onTry),
        ),
      ),
    ),
  );

  testWidgets('[QuizCard] fills the gap with the right option, once answered', (
    tester,
  ) async {
    await pumpCard(
      tester,
      const QuizQuestion(
        question: 'Che cosa manca?',
        code: '___ x = 1;',
        options: ['`var`', '`final`'],
        answer: 1,
        explanation: '',
      ),
      onTry: (_) {},
    );
    expect(find.text('___ x = 1;'), findsOneWidget);

    await tester.tap(find.text('var'));
    await tester.pumpAndSettle();
    expect(find.text('final x = 1;'), findsOneWidget);
    // Not a program: there is nothing to run.
    expect(find.text('TRY_CODE'), findsNothing);
  });

  testWidgets('[QuizCard] lets run what it asked to predict, only after', (
    tester,
  ) async {
    const code = 'void main() => print(3);';
    String? tried;
    await pumpCard(
      tester,
      const QuizQuestion(
        question: 'Che cosa stampa?',
        code: code,
        options: ['`3`', '`4`'],
        answer: 0,
        explanation: '',
      ),
      onTry: (code) => tried = code,
    );
    expect(find.text('TRY_CODE'), findsNothing);

    await tester.tap(find.text('3'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('TRY_CODE'));
    expect(tried, code);
  });
}
