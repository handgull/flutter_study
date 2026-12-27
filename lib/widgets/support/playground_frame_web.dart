import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/widgets.dart';
import 'package:flutter_study/models/enums/code_runtime.dart';
import 'package:flutter_study/widgets/support/dart_pad.dart';
import 'package:web/web.dart' as web;

Widget buildPlaygroundFrame(String code, CodeRuntime runtime) =>
    // Another code is another frame: DartPad would take it in, but go on
    // showing the output of the one before.
    _DartPad(key: ValueKey(code), code: code, runtime: runtime);

/// Speaks the protocol of DartPad's embeds: the frame says `ready`, the page
/// answers with the source.
class _DartPad extends StatefulWidget {
  const _DartPad({required this.code, required this.runtime, super.key});

  final String code;
  final CodeRuntime runtime;

  @override
  State<_DartPad> createState() => _DartPadState();
}

class _DartPadState extends State<_DartPad> {
  late final StreamSubscription<web.MessageEvent> _messages;
  web.HTMLIFrameElement? _frame;

  @override
  void initState() {
    super.initState();
    _messages = web.window.onMessage.listen(_onMessage);
  }

  @override
  Widget build(BuildContext context) => HtmlElementView.fromTagName(
    tagName: 'iframe',
    onElementCreated: (element) {
      _frame = (element as web.HTMLIFrameElement)
        ..setAttribute('sandbox', DartPad.sandbox)
        ..allow = 'clipboard-write'
        ..referrerPolicy = 'no-referrer'
        ..title = 'DartPad'
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%'
        ..src = DartPad.url(widget.code, widget.runtime);
    },
  );

  void _onMessage(web.MessageEvent event) {
    if (event.origin != DartPad.origin) return;
    final data = event.data.dartify();
    // Not only the first time: a frame moved in the page loads again. From
    // the frame on its way out, it is one more, harmless, send.
    if (data is! Map || data['type'] != 'ready') return;
    _frame?.contentWindowCrossOrigin?.postMessage(
      DartPad.source(widget.code).jsify(),
      DartPad.origin.toJS,
    );
  }

  @override
  void dispose() {
    unawaited(_messages.cancel());
    super.dispose();
  }
}
