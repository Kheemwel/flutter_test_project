import 'package:flutter_test_project/features/counter/counter_bloc.dart';
import 'package:flutter_test_project/features/counter/counter_cubit.dart';
import 'package:flutter_test_project/features/counter/counter_custom_hooks.dart';
import 'package:flutter_test_project/features/counter/counter_hooks.dart';
import 'package:flutter_test_project/features/counter/counter_riverpod.dart';
import 'package:flutter_test_project/features/counter/counter_signal.dart';
import 'package:flutter_test_project/features/counter/counter_signal_getit.dart';
import 'package:flutter_test_project/features/counter/counter_signal_provider.dart';
import 'package:flutter_test_project/features/counter/counter_signal_stateful.dart';
import 'package:material_ui/material_ui.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        spacing: 16,
        children: [
          CounterHooks(),
          CounterCustomHooks(),
          CounterRiverpod(),
          CounterCubit(),
          CounterBloc(),
          CounterSignal(),
          CounterSignalStateful(),
          CounterSignalProvider(),
          CounterSignalGetIt(),
        ],
      ),
    );
  }
}
