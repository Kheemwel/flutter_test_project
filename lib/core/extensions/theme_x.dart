import 'package:flutter_test_project/core/theme/app_semantics_colors.dart';
import 'package:material_ui/material_ui.dart';

extension ThemeX on BuildContext {
  ThemeData get themeData => Theme.of(this);
  ColorScheme get colorScheme => themeData.colorScheme;
  TextTheme get textTheme => themeData.textTheme;
  AppSemanticColors get semanticColors =>
      themeData.extension<AppSemanticColors>()!;
}
