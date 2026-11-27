import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

final _log = const CounterLog(title: 'Counter Signal Statefull');

// Rebuild everything. Wrap the widget that read signal's [.value] with SignalBuilder instead
// SignalStatefulWidget allows declaring signal locally inside the state
class CounterSignalStateful extends SignalStatefulWidget {
  const CounterSignalStateful({super.key});

  @override
  State<CounterSignalStateful> createState() => _CounterSignalState();
}

class _CounterSignalState extends State<CounterSignalStateful> {
  final FlutterSignal<int> counter = signal(0);
  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context) {
    _log.parentWidget();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.green.shade900,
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
            'Counter Signal Stateful: ${counter.value}',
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
