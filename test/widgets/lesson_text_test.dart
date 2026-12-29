import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_study/theme/theme.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // The test font draws a letter as a full square and a space as nothing: what
  // shows in a space is the background.
  testWidgets('[LessonText] shows the selection on the code as on the rest', (
    tester,
  ) async {
    final page = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        theme: LightTheme.make(),
        home: RepaintBoundary(
          key: page,
          child: const ColoredBox(
            color: Colors.white,
            child: SelectionArea(
              child: Align(
                alignment: Alignment.topLeft,
                child: LessonText('a b `c d` e'),
              ),
            ),
          ),
        ),
      ),
    );
    final text = tester.renderObject<RenderParagraph>(find.byType(RichText));
    Offset space(int offset) => text.localToGlobal(
      text
          .getBoxesForSelection(
            TextSelection(baseOffset: offset, extentOffset: offset + 1),
          )
          .single
          .toRect()
          .center,
    );

    Future<double> light(Offset point) async {
      final pixels = await tester.runAsync(() async {
        final image =
            await (page.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary)
                .toImage();
        final data = await image.toByteData();
        final start = (point.dy.floor() * image.width + point.dx.floor()) * 4;
        image.dispose();
        return data!.buffer.asUint8List(start, 3);
      });
      return ui.Color.fromARGB(
        255,
        pixels![0],
        pixels[1],
        pixels[2],
      ).computeLuminance();
    }

    final prose = space(1);
    final code = space(5);
    final proseBefore = await light(prose);
    final codeBefore = await light(code);
    expect(codeBefore, lessThan(proseBefore), reason: 'the code stands out');

    final box = tester.getRect(find.byType(RichText));
    final mouse = await tester.startGesture(
      box.centerLeft + const Offset(1, 0),
      kind: PointerDeviceKind.mouse,
    );
    await mouse.moveTo(box.centerRight - const Offset(1, 0));
    await mouse.up();
    await tester.pumpAndSettle();

    final proseChange = proseBefore - await light(prose);
    expect(proseChange, greaterThan(0.2), reason: 'the text is selected');
    expect(codeBefore - await light(code), closeTo(proseChange, 0.1));
  });
}
