import 'package:flutter_study/models/quiz_question/quiz_question.dart';

/// What the text of a question says about its code. The checker
/// (tool/check_content.dart) holds the lessons to it.
extension QuestionCode on QuizQuestion {
  static const gap = '___';

  String get _right => options[answer];

  /// The right option as code: `` `3` `` is 3. Null when it is a sentence.
  String? get _rightCode {
    final inner = _right.length > 2
        ? _right.substring(1, _right.length - 1)
        : '';
    return _right == '`$inner`' && !inner.contains('`') ? inner : null;
  }

  /// [code] with the right option in its gap.
  String? get filledCode => code?.replaceFirst(gap, _rightCode ?? gap);

  /// The lines printed by [code], split by ` / `; null when the question asks
  /// something else.
  String? get expectedOutput => switch (code) {
    final code? when code.contains('main(') && !code.contains(gap) =>
      _rightCode,
    _ => null,
  };
}
