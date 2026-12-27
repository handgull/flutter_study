import 'dart:convert';

import 'package:flutter_study/models/enums/code_runtime.dart';

/// DartPad's embed, as the browser and the webview both set it up.
class DartPad {
  const DartPad._();

  static const String origin = 'https://dartpad.dev';

  /// `allow-same-origin` gives DartPad its own origin, not ours.
  static const String sandbox =
      'allow-scripts allow-same-origin allow-popups allow-forms';

  static final _prints = RegExp(r'[pP]rint\(');

  static String url(String code, CodeRuntime runtime) =>
      '$origin/?embed=true&theme=light'
      '&sample=${runtime == CodeRuntime.flutter ? 'flutter' : 'dart'}'
      // DartPad keeps the console of a Flutter app closed.
      '${_prints.hasMatch(code) ? '&panels=%2Bconsole' : ''}';

  /// The answer to the `ready` of the frame.
  static Map<String, String> source(String code) => {
    'type': 'sourceCode',
    'sourceCode': code,
  };

  /// A page with only the frame in it, for where the app is not itself one.
  static String page(String code, CodeRuntime runtime) {
    // A `</script>` in the code would end the script of the page.
    final source = jsonEncode(DartPad.source(code)).replaceAll('<', r'\u003c');
    return '''
<!DOCTYPE html>
<html lang="it">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
html, body, iframe { width: 100%; height: 100%; margin: 0; border: 0; display: block; }
</style>
</head>
<body>
<iframe title="DartPad" sandbox="$sandbox" allow="clipboard-write" referrerpolicy="no-referrer"></iframe>
<script>
const frame = document.querySelector('iframe');
addEventListener('message', (event) => {
  if (event.origin !== '$origin' || event.data?.type !== 'ready') return;
  frame.contentWindow.postMessage($source, '$origin');
});
frame.src = '${url(code, runtime)}';
</script>
</body>
</html>
''';
  }
}
