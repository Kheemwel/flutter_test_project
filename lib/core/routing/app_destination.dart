import 'package:material_ui/material_ui.dart';

enum AppDestination {
  home(path: '/', title: 'Home', icon: Icon(Icons.home)),
  sunflower(path: '/sunflower', title: 'Sunflower', icon: Icon(Icons.sunny)),
  counter(path: '/counter', title: 'Counter', icon: Icon(Icons.calculate)),
  flutterHooks(
    path: '/flutter-hooks',
    title: 'Flutter Hooks',
    icon: Icon(Icons.phishing),
  ),
  riverpod(path: '/riverpod', title: 'Riverpod', icon: Icon(Icons.water));

  const AppDestination({
    required this.path,
    required this.title,
    required this.icon,
  });

  final String path;
  final String title;
  final Icon icon;
}
