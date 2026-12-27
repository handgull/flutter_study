import 'dart:async';

import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/extensions/question_code.dart';
import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/quiz_question/quiz_question.dart';
import 'package:flutter_study/widgets/code_view.dart';
import 'package:flutter_study/widgets/lesson_text.dart';
import 'package:material_ui/material_ui.dart';

/// A question that locks at the first answer and explains it.
class QuizCard extends StatefulWidget {
  const QuizCard({
    required this.question,
    required this.onAnswered,
    this.onTry,
    super.key,
  });

  final QuizQuestion question;

  final void Function(bool correct) onAnswered;

  /// Opens in the playground the code of the question, once answered.
  final void Function(String code)? onTry;

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> {
  int? _chosen;

  bool get _correct => _chosen == widget.question.answer;

  /// Once answered, with the right option in its gap.
  String? get _code =>
      _chosen == null ? widget.question.code : widget.question.filledCode;

  void _choose(int index) {
    setState(() => _chosen = index);
    widget.onAnswered(_correct);
    // The explanation may open under the edge of the screen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(context.scrollIntoView(policy: .keepVisibleAtEnd));
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.question;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: K.contentPadding,
      children: [
        LessonText(
          question.question,
          style: context.theme.textTheme.bodyLarge.bold,
        ),
        if (_code case final code?) CodeBox(children: [CodeText(code: code)]),
        for (final (index, option) in question.options.indexed)
          _Option(
            text: option,
            outcome: _chosen == null
                ? null
                : index == question.answer
                ? true
                : index == _chosen
                ? false
                : null,
            onTap: _chosen == null ? () => _choose(index) : null,
          ),
        if (_chosen != null) ...[
          Semantics(
            liveRegion: true,
            child: LessonText(
              _correct
                  ? '**${context.t?.rightAnswer ?? 'RIGHT_ANSWER'}** '
                        '${question.explanation}'
                  : '**${context.t?.wrongAnswer ?? 'WRONG_ANSWER'}** '
                        '${question.explanation}',
              style: context.theme.textTheme.bodyMedium,
            ),
          ),
          if (widget.onTry case final onTry?
              when question.expectedOutput != null)
            TextButton.icon(
              onPressed: () => onTry(question.code!),
              icon: const Icon(Icons.play_arrow),
              label: Text(context.t?.tryCode ?? 'TRY_CODE'),
            ),
        ],
      ],
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({required this.text, required this.outcome, this.onTap});

  final String text;

  /// Whether to mark it right or wrong; null leaves it plain.
  final bool? outcome;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (outcome) {
      true => SystemColors.success,
      false => SystemColors.red,
      null => context.theme.dividerColor.withAlpha(K.textDecorationAlpha),
    };
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(K.borderRadius),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(K.pagesPadding),
          decoration: BoxDecoration(
            color: outcome == null ? null : color.withAlpha(30),
            border: Border.all(color: color, width: outcome == null ? 1 : 2),
            borderRadius: BorderRadius.circular(K.borderRadius),
          ),
          child: Row(
            spacing: K.contentPadding,
            children: [
              Expanded(
                child: LessonText(
                  text,
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
              // An icon too: colour alone does not reach everyone.
              if (outcome case final right?)
                Icon(
                  right ? Icons.check_circle : Icons.cancel,
                  color: right ? null : SystemColors.red,
                  semanticLabel: right
                      ? context.t?.rightAnswer ?? 'RIGHT_ANSWER'
                      : context.t?.wrongAnswer ?? 'WRONG_ANSWER',
                ),
            ],
          ),
        ),
      ),
    );
  }
}
