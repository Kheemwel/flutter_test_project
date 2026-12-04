import 'package:material_ui/material_ui.dart';

typedef TabPage = ({String title, Widget page});
typedef TabPages = List<TabPage>;

class TabLayout extends StatelessWidget {
  const TabLayout({super.key, required this.tabPages});

  final TabPages tabPages;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabPages.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TabBar(
            tabAlignment: TabAlignment.start,
            tabs: tabPages.map((tab) => Tab(text: tab.title)).toList(),
            isScrollable: true,
          ),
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
