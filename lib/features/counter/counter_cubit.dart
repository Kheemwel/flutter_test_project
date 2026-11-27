import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:material_ui/material_ui.dart';

final _log = const CounterLog(title: 'Counter Cubit');

class Counter extends Cubit<int> {
  Counter() : super(0);

  void increment() => emit(state + 1);
}

class CounterCubit extends StatelessWidget {
  const CounterCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => Counter(),
      child: const _CounterCubitView(),
    );
  }
}

class _CounterCubitView extends HookWidget {
  const _CounterCubitView();

  Widget _buildWidget() {
    _log.widgetFunction();
    return const Text('Widget Function');
  }

  @override
  Widget build(BuildContext context) {
    final int counter = context.watch<Counter>().state; // Rebuild everything from here. Wrap widgets that watch state in BlocBuilder instead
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
            'Counter Cubit: $counter',
            style: context.textTheme.displayLarge,
          ),
          const _Subwidget(),
          ElevatedButton(
            onPressed: context.read<Counter>().increment,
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
