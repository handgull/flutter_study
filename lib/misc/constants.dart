import 'dart:ui';

import 'package:flutter_study/l10n/app_localizations.dart';

class K {
  K._();

  static const contentFolder = 'lib/l10n';
  static const tabletToolbarHeight = 66.5;
  static const List<Locale> languagesList = AppLocalizations.supportedLocales;
  static const pagesPadding = 12.0;
  static const borderRadius = 16.0;
  static const double contentPadding = pagesPadding / 2;
  static const double contentPaddingXs = pagesPadding / 3;
  static const double buttonHeight = 40;
  static const int textDecorationAlpha = 85;
  static const int mutedTextAlpha = 180;
  static const codeFont = 'NotoSansMono';

  /// Lines of 75 characters at most, comfortable to read.
  static const double readingWidth = 760;

  /// Below this width the playground takes the place of the lesson instead of
  /// sitting beside it.
  static const double compactWidth = 1000;
}

class SPKeys {
  SPKeys._();

  static const completedLessons = 'completedLessons';
  static const missedQuestions = 'missedQuestions';
}

class SystemColors {
  SystemColors._();

  static const yellow = Color(0xfff0d222);
  static const orange = Color(0xfff9791d);
  static const red = Color(0xffbf0000);
  static const success = Color(0xff9ced40);
}

/// On [CodeColors.background], each at 4.5:1 or more.
class CodeColors {
  CodeColors._();

  /// 0xfff3f5f8 on white, but translucent: the selection is painted under the
  /// text and under its background, and an opaque one would hide it.
  static const background = Color(0x0c002b6a);
  static const keyword = Color(0xff0b5cad);
  static const string = Color(0xff1b6e2e);
  static const comment = Color(0xff5b6672);
  static const number = Color(0xffa3450a);
  static const type = Color(0xff6b3fa0);
  static const annotation = Color(0xff7a5a00);
}
