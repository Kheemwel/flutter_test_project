import 'package:flutter_test_project/features/logs/logs_provider.dart';
import 'package:flutter_test_project/main.dart';

class CounterLog {
  const CounterLog({required this.title});

  final String title;

  // void widgetFunction() => print('$title: widget function called');
  void widgetFunction() => container.log(
    LogEntry(title: title, description: 'widget function called'),
  );
  void parentWidget() => container.log(
    LogEntry(title: title, description: 'parent widget rebuild'),
  );
  void builder() =>
      container.log(LogEntry(title: title, description: 'builder rebuild'));
  void subWidget() =>
      container.log(LogEntry(title: title, description: 'subwidget rebuild'));
}
