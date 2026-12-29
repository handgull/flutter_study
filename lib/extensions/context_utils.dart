import 'package:flutter_study/l10n/app_localizations.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

extension ContextUtils on BuildContext {
  AppLocalizations? get t => AppLocalizations.of(this);

  ThemeData get theme => Theme.of(this);

  /// Secondary text on light surfaces, still 4.5:1 on the input fill.
  Color get mutedTextColor => theme.primaryColor.withAlpha(K.mutedTextAlpha);

  bool get isCompact => MediaQuery.widthOf(this) < K.compactWidth;

  /// Scrolls this widget into view, at once where animations are turned off.
  Future<void> scrollIntoView({
    ScrollPositionAlignmentPolicy policy = .explicit,
  }) => Scrollable.ensureVisible(
    this,
    duration: MediaQuery.disableAnimationsOf(this)
        ? Duration.zero
        : const Duration(milliseconds: 350),
    curve: Curves.easeOut,
    alignmentPolicy: policy,
  );
}
