import 'package:flutter_study/extensions/text_style_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

class LightTheme {
  static const primaryColor = Color(0xff00355d);
  static const secondaryColor = Color(0xff2784e0);
  static const tertiaryColor = Color(0xff18a1ce);
  static const buttonsElevation = 2.0;

  static ThemeData make() {
    const iconTheme = IconThemeData(color: primaryColor);
    final base = ThemeData.light().textTheme.apply(
      bodyColor: primaryColor,
      displayColor: primaryColor,
    );
    final textTheme = base.copyWith(
      bodySmall: base.bodySmall?.copyWith(fontSize: 13, height: 1.4),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 15, height: 1.4),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 17, height: 1.5),
      titleMedium: base.titleMedium?.copyWith(fontSize: 18),
      titleLarge: base.titleLarge?.copyWith(fontSize: 22),
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(K.borderRadius),
    );

    return ThemeData(
      useMaterial3: true,
      visualDensity: VisualDensity.standard,
      primaryColor: primaryColor,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: tertiaryColor,
        error: SystemColors.red,
        onSecondary: Colors.white,
        onTertiary: Colors.white,
      ),
      scaffoldBackgroundColor: primaryColor,
      cardTheme: const CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(),
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: K.tabletToolbarHeight,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(color: Colors.white),
        iconTheme: iconTheme.copyWith(color: Colors.white),
        actionsIconTheme: iconTheme.copyWith(color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: buttonShape,
          textStyle: textTheme.bodyMedium.bold,
          padding: const EdgeInsets.symmetric(
            vertical: K.contentPadding,
            horizontal: K.contentPadding * 2.5,
          ),
          minimumSize: const Size(0, K.buttonHeight),
          elevation: buttonsElevation,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(K.contentPadding),
          foregroundColor: primaryColor,
          shape: buttonShape,
          textStyle: textTheme.bodyMedium?.copyWith(
            decoration: TextDecoration.underline,
            decorationColor: primaryColor.withAlpha(K.textDecorationAlpha),
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(color: primaryColor),
      iconTheme: iconTheme,
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: secondaryColor,
        linearTrackColor: primaryColor.withAlpha(30),
      ),
    );
  }
}
