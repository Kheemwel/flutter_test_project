import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/features/counter/counter_utils.dart';
import 'package:material_ui/material_ui.dart';

final _log = const CounterLog(title: 'Counter Bloc');

sealed class CounterEvent {}

class CounterIncremented extends CounterEvent {}

class Counter extends Bloc<CounterEvent, int> {
  Counter() : super(0) {
    on<CounterIncremented>((event, emit) {
      emit(state + 1);
    });
  }
}

extension CounterBlocX on BuildContext {
  // * Still rebuild the whole parent widget unless read inside a BlockBuilder
  int get counter => watch<Counter>().state;
  void increment() => read<Counter>().add(CounterIncremented());
}

class CounterBloc extends StatelessWidget {
  const CounterBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => Counter(),
      child: const _CounterBlocView(),
    );
  }
}

class _CounterBlocView extends HookWidget {
  const _CounterBlocView();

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
          Text('Counter Bloc: $counter', style: context.textTheme.displayLarge),
          // Text(
          //   'Counter Bloc: ${context.counter}',
          //   style: context.textTheme.displayLarge,
          // ),
          const _Subwidget(),
          ElevatedButton(
            onPressed: () => context.read<Counter>().add(CounterIncremented()),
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
