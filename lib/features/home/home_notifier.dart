import 'package:flutter_test_project/features/home/home_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  @override
  HomeState build() => const HomeState();

  void setBrightness(Brightness brightness) =>
      state = state.copyWith(brightness: brightness);

  void setColor(Color color) => state = state.copyWith(color: color);

  void setVariant(DynamicSchemeVariant variant) =>
      state = state.copyWith(variant: variant);

  void setContrastLevel(double contrastLevel) =>
      state = state.copyWith(contrastLevel: contrastLevel);
}

extension HomeRefX on WidgetRef {
  Brightness get brightness =>
      watch(homeProvider.select((selector) => selector.brightness));
  Color get color => watch(homeProvider.select((selector) => selector.color));
  DynamicSchemeVariant get variant =>
      watch(homeProvider.select((selector) => selector.variant));
  ColorScheme get colorScheme =>
      watch(homeProvider.select((selector) => selector.colorScheme));
  double get contrastLevel =>
      watch(homeProvider.select((selector) => selector.contrastLevel));

  void setBrightness(Brightness value) =>
      read(homeProvider.notifier).setBrightness(value);
  void setColor(Color value) => read(homeProvider.notifier).setColor(value);
  void setVariant(DynamicSchemeVariant value) =>
      read(homeProvider.notifier).setVariant(value);
  void setContrastLevel(double value) =>
      read(homeProvider.notifier).setContrastLevel(value);
}
