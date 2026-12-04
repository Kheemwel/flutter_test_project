import 'package:flutter_test_project/features/riverpod/riverpod_async.dart';
import 'package:flutter_test_project/features/riverpod/riverpod_render_list_test.dart';
import 'package:flutter_test_project/shared/widgets/tab_layout.dart';
import 'package:material_ui/material_ui.dart';

const TabPages _tabPages = [
  (title: 'Async', page: RiverpodAsync()),
  (title: 'Render List Test', page: RiverpodRenderListTest()),
];

class RiverpodPage extends StatelessWidget {
  const RiverpodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabLayout(tabPages: _tabPages);
  }
}
