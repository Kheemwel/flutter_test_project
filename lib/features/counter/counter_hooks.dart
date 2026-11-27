import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:material_ui/material_ui.dart';

final _log = const CounterLog(title: 'Counter Hooks');

class CounterHooks extends HookWidget {
  const CounterHooks({super.key});

  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> counter = useState(
      0,
    ); // rebuild everything from here
    _log.parentWidget();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.colorScheme.secondaryContainer,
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
            'Counter Hooks: ${counter.value}',
            style: context.textTheme.displayLarge,
          ),
          const _Subwidget(),
          ElevatedButton(
            onPressed: () => counter.value++,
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
