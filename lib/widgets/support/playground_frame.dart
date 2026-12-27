import 'package:flutter/widgets.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/widgets/support/playground_frame_webview.dart'
    if (dart.library.js_interop) 'playground_frame_web.dart';

/// DartPad, showing [code]. Compiler and program both run in the browser, or
/// in the webview of the phone, in an iframe of another origin that cannot
/// reach the app.
class PlaygroundFrame extends StatelessWidget {
  const PlaygroundFrame({required this.code, required this.runtime, super.key});

  final String code;
  final CodeRuntime runtime;

  @override
  Widget build(BuildContext context) => buildPlaygroundFrame(code, runtime);
}
