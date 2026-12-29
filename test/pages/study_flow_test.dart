import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/pages/lesson/lesson_page.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_study/widgets/support/playground_frame.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/models/book_fixtures.dart';
import '../utils/test_app.dart';

const _next = 'Lezione 01-02';

/// The first lesson completed: it is open to its end.
const _firstDone = StudyProgress(completedLessons: {'01-01'});

void main() {
  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('[LessonPage] completes when every question is answered, and '
      'keeps the wrong ones for the review', (tester) async {
    final progress = await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
    );

    await tapText(tester, 'errata prima');
    expect(find.textContaining('Spiegazione prima.'), findsOneWidget);
    expect(progress.state.completedLessons, isEmpty);

    // Locked: a second try does not change the answer.
    await tapText(tester, 'giusta prima');
    expect(progress.state.missedQuestions, {'01-01#0'});

    await tapText(tester, 'Continua');
    await tapText(tester, 'Continua');
    expect(progress.state.completedLessons, isEmpty);
    await tapText(tester, 'giusta seconda');
    expect(progress.state.completedLessons, {'01-01'});
    expect(progress.state.missedQuestions, {'01-01#0'});
  });

  testWidgets('[LessonPage] opens a step at a time, once the question of the '
      'one before is answered', (tester) async {
    await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
    );
    expect(find.text('Passo uno'), findsOneWidget);
    expect(find.text('Rispondi per continuare'), findsOneWidget);

    await tapText(tester, 'Continua');
    expect(find.text('Passo due'), findsNothing);

    await tapText(tester, 'errata prima');
    expect(find.text('Mancano 2 passi'), findsOneWidget);
    await tapText(tester, 'Continua');
    expect(find.text('Passo due'), findsOneWidget);
    expect(find.text('In breve'), findsNothing);

    // A step without a question holds nothing back.
    await tapText(tester, 'Continua');
    await tapText(tester, 'errata seconda');
    expect(find.text('Continua'), findsNothing);
    expect(find.text('In breve'), findsOneWidget);
  });

  testWidgets('[LessonPage] folds the code and the details until asked', (
    tester,
  ) async {
    await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
    );
    expect(find.text('print(1);'), findsOneWidget);
    await tapText(tester, 'Mostra tutto il codice (3 righe)');
    expect(find.text(codeFixture), findsOneWidget);

    expect(find.text('Un dettaglio.'), findsNothing);
    await tapText(tester, 'Per i curiosi');
    expect(find.text('Un dettaglio.'), findsOneWidget);
  });

  for (final (name, size) in [
    ('beside the lesson when wide', const Size(1400, 900)),
    ('over the lesson when narrow', const Size(420, 900)),
  ]) {
    testWidgets('[LessonPage] opens the playground $name', (tester) async {
      resizeTestView(tester, size);
      await pumpApp(
        tester,
        route: LessonRoute(id: '01-01'),
        book: bookFixture,
      );
      expect(find.byType(PlaygroundFrame), findsNothing);

      await tapText(tester, 'Prova');
      final frame = tester.widget<PlaygroundFrame>(
        find.byType(PlaygroundFrame),
      );
      expect(frame.code, codeFixture);
      final wide = size.width > 1000;
      expect(
        tester.getSize(find.byType(PlaygroundFrame)).width,
        closeTo(wide ? size.width / 2 : size.width, 2),
      );
      expect(find.text('Un testo.'), wide ? findsOneWidget : findsNothing);

      await tester.tap(find.byTooltip('Chiudi il playground'));
      await tester.pumpAndSettle();
      expect(find.byType(PlaygroundFrame), findsNothing);
      expect(find.text('Un testo.'), findsOneWidget);
    });
  }

  testWidgets('[LessonPage] back closes the playground before the lesson', (
    tester,
  ) async {
    resizeTestView(tester, const Size(420, 900));
    await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
    );
    await tapText(tester, 'Prova');
    expect(find.byType(PlaygroundFrame), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(PlaygroundFrame), findsNothing);
    expect(find.text('Un testo.'), findsOneWidget);
  });

  testWidgets('[LessonPage] stays clear of the system bars', (tester) async {
    resizeTestView(tester, const Size(420, 900));
    tester.view.padding = const FakeViewPadding(bottom: 48);
    await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
    );
    expect(tester.getBottomLeft(find.text('Continua')).dy, lessThan(900 - 48));
  });

  testWidgets('[LessonPage] opens the starter, then the solution', (
    tester,
  ) async {
    resizeTestView(tester, const Size(1400, 900));
    await pumpApp(
      tester,
      route: LessonRoute(id: '01-01'),
      book: bookFixture,
      progress: _firstDone,
    );
    String shown() =>
        tester.widget<PlaygroundFrame>(find.byType(PlaygroundFrame)).code;

    await tapText(tester, 'Risolvi nel playground');
    expect(shown(), exerciseFixture.starter);
    await tapText(tester, 'Mostra la soluzione');
    expect(shown(), exerciseFixture.solution);
  });

  testWidgets('[ReviewPage] asks the missed questions until none is left', (
    tester,
  ) async {
    final progress = await pumpApp(
      tester,
      route: const ReviewRoute(),
      book: bookFixture,
      progress: const StudyProgress(missedQuestions: {'01-01#0', '02-01#2'}),
    );

    await tapText(tester, 'giusta prima');
    // Answered right, it stays on screen with its explanation.
    expect(find.textContaining('Spiegazione prima.'), findsOneWidget);
    await tapText(tester, 'Avanti');
    await tapText(tester, 'errata seconda');
    await tapText(tester, 'Avanti');

    expect(find.textContaining('Niente da ripassare'), findsOneWidget);
    expect(progress.state.missedQuestions, {'02-01#2'});
  });

  testWidgets('[HomePage] leads to the next lesson and to the review', (
    tester,
  ) async {
    await pumpApp(
      tester,
      route: const HomeRoute(),
      book: bookFixture,
      progress: const StudyProgress(
        completedLessons: {'01-01'},
        missedQuestions: {'01-01#0'},
      ),
    );

    expect(find.text('1 lezione completata su 4'), findsOneWidget);
    expect(find.text('Sommario di codice 1'), findsOneWidget);
    expect(find.text('Che cosa insegna.'), findsOneWidget);
    expect(find.text('Capitolo 1'), findsOneWidget);
    expect(find.text('Appendice'), findsOneWidget);
    expect(find.text('Ripassa 1 domanda'), findsOneWidget);
    await tapText(tester, 'Prossima: Lezione 01-02');
    expect(find.text('Obiettivo 01-02'), findsOneWidget);
  });

  for (final (name, go) in [
    (
      'the button',
      (WidgetTester tester) => tapText(tester, 'Prossima: $_next'),
    ),
    (
      'the address bar',
      (WidgetTester tester) async {
        final context = tester.element(find.byType(LessonPage));
        // Completes when the page is left, not when it opens.
        unawaited(context.router.replacePath<void>('/lesson/01-02'));
        await tester.pumpAndSettle();
      },
    ),
  ]) {
    testWidgets('[LessonPage] starts the next lesson afresh from $name', (
      tester,
    ) async {
      resizeTestView(tester, const Size(1400, 900));
      final progress = await pumpApp(
        tester,
        route: LessonRoute(id: '01-01'),
        book: bookFixture,
        progress: _firstDone,
      );
      await tapText(tester, 'Prova');
      await tapText(tester, 'giusta prima');

      await go(tester);
      expect(find.text('Obiettivo 01-02'), findsOneWidget);
      expect(find.byType(PlaygroundFrame), findsNothing);
      expect(find.textContaining('Spiegazione'), findsNothing);
      expect(find.text('Passo due'), findsNothing);

      await tapText(tester, 'giusta prima');
      expect(progress.state.completedLessons, {'01-01'});
    });
  }

  testWidgets('[LessonPage] says so when the lesson does not exist', (
    tester,
  ) async {
    await pumpApp(
      tester,
      route: LessonRoute(id: '99-99'),
      book: bookFixture,
    );
    expect(find.text('Questa pagina non esiste.'), findsOneWidget);
  });
}
