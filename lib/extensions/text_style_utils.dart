import 'package:material_ui/material_ui.dart';

extension TextStyleUtils on TextStyle? {
  TextStyle? get bold => this?.copyWith(fontWeight: FontWeight.bold);
}
