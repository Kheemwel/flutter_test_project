import 'package:flutter_test_project/features/logs/logs_provider.dart';

class CounterLog {
  const CounterLog({required this.title});

  final String title;

  // void widgetFunction() => print('$title: widget function called');
  void widgetFunction() =>
      AppLogger.log(title: title, description: 'widget function called');
  void parentWidget() =>
      AppLogger.log(title: title, description: 'parent widget rebuild');
  void builder() => AppLogger.log(title: title, description: 'builder rebuild');
  void subWidget() =>
      AppLogger.log(title: title, description: 'subwidget rebuild');
}
