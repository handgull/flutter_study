import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/widgets/support/dart_pad.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

Widget buildPlaygroundFrame(String code, CodeRuntime runtime) =>
    // Neither the desktop nor the widget tests have a webview.
    WebViewPlatform.instance == null
    ? const SizedBox.shrink()
    : _DartPad(key: ValueKey(code), code: code, runtime: runtime);

/// The same iframe of the web, in a page of its own. The webview gives it no
/// channel to the app.
class _DartPad extends StatefulWidget {
  const _DartPad({required this.code, required this.runtime, super.key});

  final String code;
  final CodeRuntime runtime;

  @override
  State<_DartPad> createState() => _DartPadState();
}

class _DartPadState extends State<_DartPad> {
  final _controller = WebViewController();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await _controller.setNavigationDelegate(
      NavigationDelegate(onNavigationRequest: _onNavigation),
    );
    await _controller.loadHtmlString(
      DartPad.page(widget.code, widget.runtime),
      // DartPad starts only in a secure context, and a page without an address
      // is not one. This never resolves, and is not the origin of the frame.
      baseUrl: 'https://flutter-study.invalid/',
    );
  }

  /// The links of DartPad would take the place of the playground.
  NavigationDecision _onNavigation(NavigationRequest request) {
    if (!request.isMainFrame) return NavigationDecision.navigate;
    final uri = Uri.tryParse(request.url);
    if (uri != null && uri.isScheme('https')) unawaited(launchUrl(uri));
    return NavigationDecision.prevent;
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(controller: _controller);
}
