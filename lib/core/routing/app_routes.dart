import 'package:flutter_test_project/core/routing/app_shell.dart';
import 'package:flutter_test_project/features/counter/counter_page.dart';
import 'package:flutter_test_project/features/flutter_hooks/flutter_hooks_page.dart';
import 'package:flutter_test_project/features/home/home_page.dart';
import 'package:flutter_test_project/features/riverpod/riverpod_page.dart';
import 'package:flutter_test_project/features/sunflower/sunflower_page.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

part 'app_routes.g.dart';

@TypedStatefulShellRoute<AppShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<HomePageBranch>(
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<HomePageRoute>(path: '/'),
      ],
    ),
    TypedStatefulShellBranch<SunflowerPageBranch>(
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<SunflowerPageRoute>(path: '/sunflower'),
      ],
    ),
    TypedStatefulShellBranch<CounterPageBranch>(
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<CounterPageRoute>(path: '/counter'),
      ],
    ),
    TypedStatefulShellBranch<FlutterHooksPageBranch>(
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<FlutterHooksPageRoute>(path: '/flutter-hooks'),
      ],
    ),
    TypedStatefulShellBranch<RiverpodPageBranch>(
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<RiverpodPageRoute>(path: '/riverpod'),
      ],
    ),
  ],
)
class AppShellRoute extends StatefulShellRouteData {
  const AppShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => AppShell(navigationShell: navigationShell);
}

class HomePageBranch extends StatefulShellBranchData {
  const HomePageBranch();
}

class HomePageRoute extends GoRouteData with $HomePageRoute {
  const HomePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const HomePage();
}

class SunflowerPageBranch extends StatefulShellBranchData {
  const SunflowerPageBranch();
}

class SunflowerPageRoute extends GoRouteData with $SunflowerPageRoute {
  const SunflowerPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SunflowerPage();
}

class CounterPageBranch extends StatefulShellBranchData {
  const CounterPageBranch();
}

class CounterPageRoute extends GoRouteData with $CounterPageRoute {
  const CounterPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CounterPage();
}

class FlutterHooksPageBranch extends StatefulShellBranchData {
  const FlutterHooksPageBranch();
}

class FlutterHooksPageRoute extends GoRouteData with $FlutterHooksPageRoute {
  const FlutterHooksPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const FlutterHooksPage();
}

class RiverpodPageBranch extends StatefulShellBranchData {
  const RiverpodPageBranch();
}

class RiverpodPageRoute extends GoRouteData with $RiverpodPageRoute {
  const RiverpodPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RiverpodPage();
}
