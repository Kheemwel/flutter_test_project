import 'package:flutter_test_project/shared/widgets/render_list_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'riverpod_render_list_test.g.dart';

@riverpod
class SearchController extends _$SearchController {
  @override
  String build() => '';

  void setValue(String value) => state = value;
}

@riverpod
class ItemCountController extends _$ItemCountController {
  @override
  int build() => 10;

  void setValue(int value) => state = value;
}

@riverpod
List<String> itemList(Ref ref) {
  final int itemCount = ref.watch(itemCountControllerProvider);
  final String search = ref.watch(searchControllerProvider);

  final List<String> items = List.generate(
    itemCount,
    (count) => 'Item: $count',
  );

  return items.where((item) => item.contains(search)).toList();
}

class RiverpodRenderListTest extends ConsumerWidget {
  const RiverpodRenderListTest({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RenderListTest(
      items: ref.watch(itemListProvider),
      onSearchChanged: ref.read(searchControllerProvider.notifier).setValue,
      onItemsCountChanged: ref
          .read(itemCountControllerProvider.notifier)
          .setValue,
    );
  }
}
