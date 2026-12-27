import 'package:flutter/widgets.dart';

mixin ResolutionMixin {
  /// Below this width the playground takes the place of the lesson instead of
  /// sitting beside it.
  static const double compactWidth = 1000;

  static bool isCompactGlobal(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactWidth;
}
