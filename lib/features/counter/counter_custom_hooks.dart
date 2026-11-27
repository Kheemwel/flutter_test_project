import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:material_ui/material_ui.dart';

final _log = const CounterLog(title: 'Counter Custom Hooks');

typedef CounterHook = ({int value, void Function() increment});

CounterHook useCounter({int initialValue = 0}) {
  final ValueNotifier<int> counter = useState(initialValue);

  void increment() => counter.value++;

  return (value: counter.value, increment: increment);
}

class CounterCustomHooks extends HookWidget {
  const CounterCustomHooks({super.key});

  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context) {
    final CounterHook counter = useCounter(); // rebuild everything from here
    _log.parentWidget();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.colorScheme.tertiaryContainer,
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
            'Counter Custom Hooks: ${counter.value}',
            style: context.textTheme.displayLarge,
          ),
          const _Subwidget(),
          ElevatedButton(
            onPressed: counter.increment,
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
