import 'package:flutter_test_project/core/theme/accent_family.dart';
import 'package:material_ui/material_ui.dart';

class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  factory AppSemanticColors.forBrightness(
    Brightness brightness, {
    DynamicSchemeVariant variant = DynamicSchemeVariant.fidelity,
    double contrastLevel = 0.0,
  }) {
    build(Color color) => AccentFamily.fromSeed(
      color,
      brightness: brightness,
      variant: variant,
      contrastLevel: contrastLevel,
    );

    return AppSemanticColors(
      success: build(Colors.green),
      warning: build(Colors.amber),
      info: build(Colors.lightBlue),
      error: build(Colors.red),
    );
  }

  const AppSemanticColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.error,
  });

  final AccentFamily success;
  final AccentFamily warning;
  final AccentFamily info;
  final AccentFamily error;

  @override
  AppSemanticColors copyWith({
    AccentFamily? success,
    AccentFamily? warning,
    AccentFamily? info,
    AccentFamily? error,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      error: error ?? this.error,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: success.lerp(other.success, t),
      warning: warning.lerp(other.warning, t),
      info: info.lerp(other.info, t),
      error: error.lerp(other.error, t),
    );
  }
}
