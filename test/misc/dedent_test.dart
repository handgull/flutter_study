import 'package:flutter_study/misc/dedent.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('[dedent] keeps the inner margins and ignores the empty lines', () {
    expect(dedent('    a(\n\n      b,\n    );'), 'a(\n\n  b,\n);');
    expect(dedent('a\n  b'), 'a\n  b');
    expect(dedent(' \n'), ' \n');
  });
}
