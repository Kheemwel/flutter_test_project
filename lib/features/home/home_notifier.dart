import 'package:flutter_test_project/features/home/home_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  @override
  HomeState build() => const HomeState();

  void setDarkMode(bool isDarkMode) =>
      state = state.copyWith(isDarkMode: isDarkMode);

  void setColor(Color color) => state = state.copyWith(color: color);

  void setVariant(DynamicSchemeVariant variant) =>
      state = state.copyWith(variant: variant);
}

extension HomeRefX on WidgetRef {
  bool get isDarkMode =>
      watch(homeProvider.select((selector) => selector.isDarkMode));
  Color get color => watch(homeProvider.select((selector) => selector.color));
  DynamicSchemeVariant get variant =>
      watch(homeProvider.select((selector) => selector.variant));
  ColorScheme get colorScheme =>
      watch(homeProvider.select((selector) => selector.colorScheme));

  void setDarkMode(bool value) =>
      read(homeProvider.notifier).setDarkMode(value);
  void setColor(Color value) => read(homeProvider.notifier).setColor(value);
  void setVariant(DynamicSchemeVariant value) =>
      read(homeProvider.notifier).setVariant(value);
}
