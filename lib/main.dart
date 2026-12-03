import 'package:flutter_test_project/core/routing/router.dart';
import 'package:flutter_test_project/core/theme/app_semantics_colors.dart';
import 'package:flutter_test_project/features/home/home_notifier.dart';
import 'package:get_it/get_it.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

final container = ProviderContainer();

void main() {
  GetIt.I.registerSingleton<Signal<int>>(signal(0));

  runApp(
    UncontrolledProviderScope(container: container, child: const MainApp()),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: ref.colorScheme,
        extensions: [
          AppSemanticColors.forBrightness(
            ref.brightness,
            variant: ref.variant,
            contrastLevel: ref.contrastLevel,
          ),
        ],
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
