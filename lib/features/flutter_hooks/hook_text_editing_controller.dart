import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/features/logs/logs_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HookTextEditingController extends HookConsumerWidget {
  const HookTextEditingController({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController textFieldController =
        useTextEditingController();

    // This tells the hook to rebuild the widget whenever the controller updates (i.e. when typing)
    useListenable(textFieldController);

    ref.log(
      LogEntry(title: 'HookTextEditingController', description: 'build() run'),
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Text('Text Input: ${textFieldController.text}'),
        TextField(
          controller: textFieldController,
          decoration: InputDecoration(
            labelText: 'Text Field',
            hintText: 'Type something...',
            prefixIcon: const Icon(
              Icons.edit,
            ), // Icon inside the field on the left
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ],
    );
  }
}
