import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test_project/shared/widgets/render_list_test.dart';
import 'package:material_ui/material_ui.dart';

typedef RenderListHook = ({
  List<String> items,
  ValueNotifier<int> itemCount,
  ValueNotifier<String> search,
});

RenderListHook _useRenderListTest() {
  final ValueNotifier<String> search = useState('');
  final ValueNotifier<int> itemCount = useState(10);

  // Only re-generates when itemCount changes
  final List<String> items = useMemoized(
    () => List.generate(itemCount.value, (count) => 'Item: $count'),
    [itemCount.value],
  );

  // Only re-filters when items or search query changes
  final List<String> filteredList = useMemoized(
    () => items.where((item) => item.contains(search.value)).toList(),
    [items, search.value],
  );

  return (items: filteredList, search: search, itemCount: itemCount);
}

class HookRenderListTest extends HookWidget {
  const HookRenderListTest({super.key});

  @override
  Widget build(BuildContext context) {
    final RenderListHook hook = _useRenderListTest();
    return RenderListTest(
      items: hook.items,
      onSearchChanged: (search) => hook.search.value = search,
      onItemsCountChanged: (count) => hook.itemCount.value = count,
    );
  }
}
