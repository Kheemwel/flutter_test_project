import 'package:flutter_test_project/features/flutter_hooks/hook_render_list_test.dart';
import 'package:flutter_test_project/features/flutter_hooks/hook_text_editing_controller.dart';
import 'package:flutter_test_project/features/flutter_hooks/hook_use_state.dart';
import 'package:flutter_test_project/shared/widgets/tab_layout.dart';
import 'package:material_ui/material_ui.dart';

const TabPages _tabPages = [
  (title: 'useState()', page: HookUseState()),
  (title: 'useTextEditingController()', page: HookTextEditingController()),
  (title: 'Render List Test', page: HookRenderListTest()),
];

class FlutterHooksPage extends StatelessWidget {
  const FlutterHooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabLayout(tabPages: _tabPages);
  }
}
