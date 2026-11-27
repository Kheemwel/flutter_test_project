import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

final _log = const CounterLog(title: 'Counter Signal GetIt');

// Rebuild everything. Wrap the widget that read signal's [.value] with SignalBuilder instead
// Must be a SignalWidget to trigger rebuild for [.value]
class CounterSignalGetIt extends SignalWidget {
  const CounterSignalGetIt({super.key});

  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context) {
    final Signal<int> counter = GetIt.I.get<Signal<int>>();
    _log.parentWidget();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.purple.shade900,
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
          // * Trigger whole parent widget rebuild
          Text(
            'Counter Signal GetIt: ${counter.value}',
            style: context.textTheme.displayLarge,
          ),
          // * Both works in StatelessWidget and SignalWidget
          // SignalBuilder(
          //   builder: (_) => Text(
          //     'Counter Signal: ${counter.value}',
          //     style: context.textTheme.displayLarge,
          //   ),
          // ),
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
