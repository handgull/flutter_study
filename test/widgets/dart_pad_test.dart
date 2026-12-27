import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/widgets/support/dart_pad.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('[DartPad] the code cannot get out of the script of the page', () {
    final page = DartPad.page(
      "void main() => print('</script><b>');",
      CodeRuntime.dart,
    );
    expect('</script>'.allMatches(page), hasLength(1));
    expect(page, contains(r'\u003c/script>\u003cb>'));
  });

  test('[DartPad] opens the console only for what prints', () {
    expect(
      DartPad.url("debugPrint('a');", CodeRuntime.flutter),
      endsWith('&sample=flutter&panels=%2Bconsole'),
    );
    expect(
      DartPad.url('void main() {}', CodeRuntime.dart),
      endsWith('&sample=dart'),
    );
  });
}
