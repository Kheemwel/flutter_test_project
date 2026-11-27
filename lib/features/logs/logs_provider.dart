import 'dart:async';

import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/core/theme/accent_family.dart';
import 'package:flutter_test_project/core/theme/app_semantics_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logs_provider.g.dart';

enum LogType { success, warning, info, error }

extension LogTypeUI on LogType {
  AccentFamily getColor(BuildContext context) {
    final AppSemanticColors semanticColors = context.semanticColors;

    switch (this) {
      case LogType.success:
        return semanticColors.success;
      case LogType.warning:
        return semanticColors.warning;
      case LogType.info:
        return semanticColors.info;
      case LogType.error:
        return semanticColors.error;
    }
  }

  IconData get icon {
    switch (this) {
      case LogType.success:
        return Icons.check_circle_outline;
      case LogType.warning:
        return Icons.warning_amber_rounded;
      case LogType.info:
        return Icons.info_outline;
      case LogType.error:
        return Icons.error_outline;
    }
  }
}

typedef LogData = ({
  String title,
  String description,
  LogType type,
  DateTime timeStamp,
});

@riverpod
class LogsNotifier extends _$LogsNotifier {
  @override
  List<LogData> build() => const [];

  void log(LogData log) {
    state = [...state, log];
  }

  void clear() => state = [];
}

extension LogsProviderX on WidgetRef {
  LogsNotifier get _notifier => read(logsProvider.notifier);

  List<LogData> get logs => watch(logsProvider);

  void log(LogData log) => _notifier.log(log);
  void clear() => _notifier.clear();
}

class AppLogger {
  static final List<LogData> _logs = [];
  static final _controller = StreamController<List<LogData>>.broadcast();

  static List<LogData> get logs => List.unmodifiable(_logs); // anyone can read
  static Stream<List<LogData>> get stream => _controller.stream;

  static void log({
    required String title,
    required String description,
    LogType type = LogType.info,
    DateTime? timeStamp,
  }) {
    final LogData data = (
      title: title,
      description: description,
      type: type,
      timeStamp: timeStamp ?? DateTime.now(),
    );
    _logs.add(data);
    _controller.add(logs); // announce the new full list
  }

  static void clear() {
    _logs.clear();
    _controller.add(logs);
  }
}
