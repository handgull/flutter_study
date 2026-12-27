import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/code_highlighter.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/misc/dedent.dart';
import 'package:material_ui/material_ui.dart';

class CodeView extends StatefulWidget {
  const CodeView({
    required this.title,
    required this.code,
    this.focus,
    this.language = 'dart',
    this.onTry,
    super.key,
  });

  final String title;
  final String code;

  /// The part of [code] shown until the reader asks for the whole.
  final String? focus;
  final String language;

  /// Opens the code in the playground; null for what cannot run there.
  final VoidCallback? onTry;

  @override
  State<CodeView> createState() => _CodeViewState();
}

class _CodeViewState extends State<CodeView> {
  bool _whole = false;

  @override
  Widget build(BuildContext context) {
    final focus = widget.focus;
    return CodeBox(
      children: [
        Row(
          spacing: K.contentPadding,
          children: [
            Expanded(
              child: Text(
                widget.title,
                style: context.theme.textTheme.bodyMedium.bold,
              ),
            ),
            IconButton(
              onPressed: () =>
                  Clipboard.setData(ClipboardData(text: widget.code)),
              icon: const Icon(Icons.copy, size: 20),
              tooltip: context.t?.copyCode ?? 'COPY_CODE',
            ),
            if (widget.onTry case final onTry?)
              ElevatedButton.icon(
                onPressed: onTry,
                icon: const Icon(Icons.play_arrow),
                label: Text(context.t?.tryCode ?? 'TRY_CODE'),
              ),
          ],
        ),
        CodeText(
          code: focus == null || _whole ? widget.code : dedent(focus),
          language: widget.language,
        ),
        if (focus != null)
          TextButton(
            onPressed: () => setState(() => _whole = !_whole),
            child: Text(
              _whole
                  ? context.t?.showFocus ?? 'SHOW_FOCUS'
                  : context.t?.showAllCode(
                          const LineSplitter()
                              .convert(widget.code.trimRight())
                              .length,
                        ) ??
                        'SHOW_ALL_CODE',
            ),
          ),
      ],
    );
  }
}

/// The background of the code.
class CodeBox extends StatelessWidget {
  const CodeBox({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(K.pagesPadding),
    decoration: BoxDecoration(
      color: CodeColors.background,
      borderRadius: BorderRadius.circular(K.borderRadius),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: K.contentPadding,
      children: children,
    ),
  );
}

/// Highlighted code that scrolls sideways instead of wrapping.
class CodeText extends StatelessWidget {
  const CodeText({required this.code, this.language = 'dart', super.key});

  final String code;
  final String language;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Text.rich(
      TextSpan(
        children: language.startsWith('dart')
            ? highlightDart(code.trimRight())
            : [TextSpan(text: code.trimRight())],
      ),
      style: context.theme.textTheme.bodyMedium?.copyWith(
        fontFamily: K.codeFont,
        fontSize: 13.5,
        height: 1.5,
      ),
      softWrap: false,
    ),
  );
}
