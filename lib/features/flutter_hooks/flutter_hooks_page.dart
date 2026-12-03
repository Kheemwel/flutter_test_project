import 'package:flutter_test_project/features/flutter_hooks/hook_render_list_test.dart';
import 'package:flutter_test_project/features/flutter_hooks/hook_text_editing_controller.dart';
import 'package:flutter_test_project/features/flutter_hooks/hook_use_state.dart';
import 'package:material_ui/material_ui.dart';

const List<({String title, Widget page})> tabPages = [
  (title: 'useState()', page: HookUseState()),
  (title: 'useTextEditingController()', page: HookTextEditingController()),
  (title: 'Render List Test', page: HookRenderListTest()),
];

class FlutterHooksPage extends StatelessWidget {
  const FlutterHooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabPages.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TabBar(tabs: tabPages.map((tab) => Tab(text: tab.title)).toList()),
          // 3. MUST be wrapped in Expanded so TabBarView knows its boundaries
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TabBarView(
                children: tabPages.map((page) => page.page).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
