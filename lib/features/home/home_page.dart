import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/home/home_notifier.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

const Map<String, Color> materialColors = {
  'Red': Colors.red,
  'Pink': Colors.pink,
  'Purple': Colors.purple,
  'Deep Purple': Colors.deepPurple,
  'Indigo': Colors.indigo,
  'Blue': Colors.blue,
  'Light Blue': Colors.lightBlue,
  'Cyan': Colors.cyan,
  'Teal': Colors.teal,
  'Green': Colors.green,
  'Light Green': Colors.lightGreen,
  'Lime': Colors.lime,
  'Yellow': Colors.yellow,
  'Amber': Colors.amber,
  'Orange': Colors.orange,
  'Deep Orange': Colors.deepOrange,
  'Brown': Colors.brown,
  'Grey': Colors.grey,
  'Blue Grey': Colors.blueGrey,
};

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 32,
              runSpacing: 32,
              alignment: WrapAlignment.center,
              children: [
                Consumer(
                  builder:
                      (BuildContext context, WidgetRef ref, Widget? child) {
                        final isDarkMode = ref.brightness == Brightness.dark;
                        return IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: context.colorScheme.inverseSurface,
                          ),
                          onPressed: () => ref.setBrightness(
                            isDarkMode ? Brightness.light : Brightness.dark,
                          ),
                          icon: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: RotationTransition(
                                      turns: animation,
                                      child: child,
                                    ),
                                  );
                                },
                            child: Icon(
                              isDarkMode
                                  ? Icons.nightlight_round
                                  : Icons.wb_sunny_rounded,
                              key: ValueKey<bool>(isDarkMode),
                              color: isDarkMode
                                  ? Colors.lightBlue
                                  : Colors.yellow,
                            ),
                          ),
                        );
                      },
                ),
                Consumer(
                  builder: (context, ref, child) {
                    return _Dropdown(
                      label: 'Variant',
                      initialValue: DynamicSchemeVariant.fidelity,
                      entries: DynamicSchemeVariant.values
                          .map(
                            (variant) => DropdownMenuEntry(
                              value: variant,
                              label: variant.name,
                            ),
                          )
                          .toList(),
                      onSelected: (value) => ref.setVariant(value!),
                    );
                  },
                ),
                Consumer(
                  builder: (context, ref, child) {
                    return _Dropdown(
                      label: 'Colors',
                      initialValue: Colors.lightBlue,
                      entries: materialColors.entries
                          .map(
                            (color) => DropdownMenuEntry(
                              value: color.value,
                              label: color.key,
                            ),
                          )
                          .toList(),
                      onSelected: (value) => ref.setColor(value!),
                    );
                  },
                ),
                Consumer(
                  builder:
                      (BuildContext context, WidgetRef ref, Widget? child) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Contrast Level'),
                            Slider(
                              min: -1.0,
                              max: 1.0,
                              divisions: 4,
                              value: ref.contrastLevel,
                              label: ref.contrastLevel.toStringAsFixed(1),
                              onChanged: ref.setContrastLevel,
                            ),
                            // Padding aligns the text roughly with the slider's internal track padding (24.0 default)
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('-1.0'),
                                  Text('-0.5'),
                                  Text('0.0'),
                                  Text('0.5'),
                                  Text('1.0'),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                ),
              ],
            ),
          ),
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              final ColorScheme color = ref.colorScheme;
              final List<({String label, Color color, Color onColor})>
              colorList = [
                (
                  label: 'Primary',
                  color: color.primary,
                  onColor: color.onPrimary,
                ),
                (
                  label: 'Primary Container',
                  color: color.primaryContainer,
                  onColor: color.onPrimaryContainer,
                ),
                (
                  label: 'Secondary',
                  color: color.secondary,
                  onColor: color.onSecondary,
                ),
                (
                  label: 'Secondary Container',
                  color: color.secondaryContainer,
                  onColor: color.onSecondaryContainer,
                ),
                (
                  label: 'Tertiary',
                  color: color.tertiary,
                  onColor: color.onTertiary,
                ),
                (
                  label: 'Tertiary Container',
                  color: color.tertiaryContainer,
                  onColor: color.onTertiaryContainer,
                ),
                (label: 'Error', color: color.error, onColor: color.onError),
                (
                  label: 'Error Container',
                  color: color.errorContainer,
                  onColor: color.onErrorContainer,
                ),
                (
                  label: 'Surface',
                  color: color.surface,
                  onColor: color.onSurface,
                ),
                (
                  label: 'Surface Variant',
                  color: color
                      .surfaceContainerHighest, // updated Material 3 naming
                  onColor: color.onSurfaceVariant,
                ),
                (
                  label: 'Outline',
                  color: color.outline,
                  onColor: color.onSurface,
                ),
                (
                  label: 'Inverse Surface',
                  color: color.inverseSurface,
                  onColor: color.onInverseSurface,
                ),
              ];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: colorList
                    .map(
                      (item) => _ColorPreview(
                        backgroundColor: item.color,
                        textColor: item.onColor,
                        text: item.label,
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  const _Dropdown({
    required this.label,
    required this.initialValue,
    required this.entries,
    required this.onSelected,
  });

  final String label;
  final T initialValue;
  final List<DropdownMenuEntry<T>> entries;
  final void Function(T? value) onSelected;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<T>(
      label: const Text('Variant'),
      initialSelection: initialValue,
      dropdownMenuEntries: entries,
      onSelected: onSelected,
    );
  }
}

class _ColorPreview extends StatelessWidget {
  const _ColorPreview({
    required this.backgroundColor,
    required this.textColor,
    required this.text,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge?.copyWith(color: textColor),
        ),
      ),
    );
  }
}
