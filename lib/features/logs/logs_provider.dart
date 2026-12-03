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

class LogEntry {
  LogEntry({
    required this.title,
    required this.description,
    this.type = LogType.info,
    DateTime? timeStamp,
  }) : timeStamp = timeStamp ?? DateTime.now();

  final String title;
  final String description;
  final LogType type;
  final DateTime timeStamp;
}

@Riverpod(keepAlive: true)
class LogsNotifier extends _$LogsNotifier {
  @override
  List<LogEntry> build() => const [];

  void log(LogEntry log) {
    Future(() => state = [...state, log]);
    // state = [...state, log]; // This will crash the app if you open the CounterPage
  }

  void clear() => state = [];
}

extension LogsProviderX on WidgetRef {
  LogsNotifier get _notifier => read(logsProvider.notifier);

  List<LogEntry> get logs => watch(logsProvider);

  void log(LogEntry log) => _notifier.log(log);
  void clear() => _notifier.clear();
}

extension LogContainerX on ProviderContainer {
  LogsNotifier get _notifier => read(logsProvider.notifier);

  List<LogEntry> get logs => read(logsProvider);

  void log(LogEntry log) => _notifier.log(log);
  void clear() => _notifier.clear();
}
