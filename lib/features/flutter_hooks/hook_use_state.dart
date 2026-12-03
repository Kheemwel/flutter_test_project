import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/features/logs/logs_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HookUseState extends HookConsumerWidget {
  const HookUseState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ValueNotifier<int> counter = useState(0);
    ref.log(LogEntry(title: 'HookUseState', description: 'build() run'));
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Text('Counter: ${counter.value}'),
        FilledButton(
          onPressed: () => counter.value++,
          child: const Text('Increment'),
        ),
      ],
    );
  }
}
