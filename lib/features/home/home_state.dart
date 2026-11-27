import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(true) bool isDarkMode,
    @Default(Colors.lightBlue) Color color,
    @Default(DynamicSchemeVariant.fidelity) DynamicSchemeVariant variant,
  }) = _HomeState;

  const HomeState._();

  ColorScheme get colorScheme => ColorScheme.fromSeed(
    seedColor: color,
    brightness: isDarkMode ? Brightness.dark : Brightness.light,
    dynamicSchemeVariant: variant,
  );
}
