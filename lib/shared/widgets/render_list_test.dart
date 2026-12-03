import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/core/theme/outline_textfield_decoration.dart';
import 'package:material_ui/material_ui.dart';

const _itemsCount = [
  10,
  50,
  100,
  500,
  1000,
  5000,
  10000,
  50000,
  100000,
  500000,
  1000000,
  5000000,
];

class RenderListTest extends HookWidget {
  const RenderListTest({
    super.key,
    required this.items,
    required this.onSearchChanged,
    required this.onItemsCountChanged,
    this.useColumn = false,
  });

  final List<String> items;
  final void Function(String) onSearchChanged;
  final void Function(int) onItemsCountChanged;
  final bool useColumn;

  @override
  Widget build(BuildContext context) {
    final TextEditingController textFieldController =
        useTextEditingController();
    final ValueNotifier<bool> toggleColumn = useState(useColumn);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Row(
          spacing: 16,
          children: [
            Expanded(
              child: TextField(
                controller: textFieldController,
                onChanged: onSearchChanged,
                decoration: outlineTextFieldDecoration(
                  labelText: 'Search',
                  hintText: 'Type item name...',
                  prefixIcon: Icons.search,
                ),
              ),
            ),
            DropdownMenu(
              initialSelection: 10,
              onSelected: (count) => onItemsCountChanged(count!),
              dropdownMenuEntries: _itemsCount
                  .map(
                    (count) => DropdownMenuEntry(
                      value: count,
                      label: count.toString(),
                    ),
                  )
                  .toList(),
            ),
            Column(
              spacing: 4,
              children: [
                const Text('Use Column?'),
                Switch(
                  value: toggleColumn.value,
                  onChanged: (value) => toggleColumn.value = value,
                ),
              ],
            ),
          ],
        ),
        Expanded(
          child: toggleColumn.value
              ? SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: items.indexed
                        .map(
                          (e) => Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 16,
                            ),
                            decoration: BoxDecoration(
                              color: e.$1 % 2 == 0
                                  ? context.colorScheme.primaryContainer
                                  : context.colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(4),
                            ),

                            child: Text(e.$2),
                          ),
                        )
                        .toList(),
                  ),
                )
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    // Wrap in Material to prevent ListTile's tileColor bleed to the background
                    return Material(
                      child: ListTile(
                        title: Text(items[index]),
                        tileColor: index % 2 == 0
                            ? context.colorScheme.secondaryContainer
                            : context.colorScheme.tertiaryContainer,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
