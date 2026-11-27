import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

final _log = const CounterLog(title: 'Counter Riverpod');

class CounterNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
}

final counterProvider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);

extension CounterRef on WidgetRef {
  // * Still rebuild the whole parent widget unless use inside a Consumer
  int get counter => watch(counterProvider);
  void increment() => read(counterProvider.notifier).increment();
}

class CounterRiverpod extends ConsumerWidget {
  const CounterRiverpod({super.key});

  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int counter = ref.watch(counterProvider); // Rebuild everything from here. Wrap widgets that watch state in Consumer instead
    _log.parentWidget();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        spacing: 8,
        children: [
          Builder(
            builder: (BuildContext context) {
              _log.builder();
              return const Text('Builder');
            },
          ),
          _buildWidget(),
          Text(
            'Counter Riverpod: $counter',
            style: context.textTheme.displayLarge,
          ),
          const _Subwidget(),
          ElevatedButton(
            onPressed: ref.read(counterProvider.notifier).increment,
            child: Text('Increment', style: context.textTheme.displaySmall),
          ),
        ],
      ),
    );
  }
}

class _Subwidget extends StatelessWidget {
  const _Subwidget();

  @override
  Widget build(BuildContext context) {
    _log.subWidget();
    return const Text('Subwidget');
  }
}
