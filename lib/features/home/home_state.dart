import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(Brightness.dark) Brightness brightness,
    @Default(Colors.lightBlue) Color color,
    @Default(DynamicSchemeVariant.fidelity) DynamicSchemeVariant variant,
    @Default(0.0) double contrastLevel,
  }) = _HomeState;

  const HomeState._();

  ColorScheme get colorScheme => ColorScheme.fromSeed(
    seedColor: color,
    brightness: brightness,
    dynamicSchemeVariant: variant,
    contrastLevel: contrastLevel,
  );
}
