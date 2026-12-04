import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/core/routing/app_destination.dart';
import 'package:flutter_test_project/features/logs/show_logs_modal.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  final List<AppDestination> _appRoutes = AppDestination.values;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: context.colorScheme.onPrimaryContainer,
        title: const Text('Kheemwel \'s Flutter Playground'),
        backgroundColor: context.colorScheme.primaryContainer,
      ),
      drawer: NavigationDrawer(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          Navigator.pop(context); // close the drawer
          context.go(_appRoutes[index].path);
        },
        children: [
          Container(
            color: context.colorScheme.primaryContainer,
            padding: const EdgeInsetsGeometry.fromLTRB(12, 14, 12, 14),
            child: Text(
              'Pages',
              style: context.textTheme.titleLarge?.copyWith(
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ..._appRoutes.map((route) {
            final isSelected = route.index == navigationShell.currentIndex;
            return NavigationDrawerDestination(
              icon: route.icon,
              label: Text(
                route.title,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurface,
                ),
              ),
              selectedIcon: Icon(
                route.icon.icon,
                color: context.colorScheme.primary,
              ),
            );
          }),
        ],
      ),
      body: SafeArea(minimum: const EdgeInsets.all(4), child: navigationShell),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () => showLogsModal(context),
        tooltip: 'View Logs',
        child: const Icon(Icons.list_alt),
      ),
    );
  }
}
