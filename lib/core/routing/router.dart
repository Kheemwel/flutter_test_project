import 'package:flutter_test_project/core/routing/app_routes.dart';
import 'package:flutter_test_project/core/routing/not_found_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: '/',
  errorBuilder: (_, _) => const NotFoundPage(),
  routes: $appRoutes,
);
