import 'package:flutter/scheduler.dart';
import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/core/theme/accent_family.dart';
import 'package:flutter_test_project/core/utils/datetime_formatter.dart';
import 'package:flutter_test_project/features/logs/logs_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

void showLogsModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => const _LogsModalSheet(),
  );
}

// Change to HookConsumerWidget
class _LogsModalSheet extends HookConsumerWidget {
  const _LogsModalSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Automatically handles controller initialization and disposal
    final ScrollController scrollController = useScrollController();

    // Automatically jump to the bottom of the list once the modal renders
    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      });
      return null;
    }, const []); // Empty list ensures this runs only once on init

    void scrollToTop() {
      scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    void scrollToBottom() {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text('Logs', style: context.textTheme.titleLarge),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.arrow_upward),
                tooltip: 'Jump to Top',
                onPressed: scrollToTop,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_downward),
                tooltip: 'Jump to Bottom',
                onPressed: scrollToBottom,
              ),
              const SizedBox(width: 8),
              const FilledButton(
                onPressed: AppLogger.clear,
                child: Text('Clear Logs'),
              ),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: StreamBuilder<List<LogData>>(
            stream: AppLogger.stream,
            initialData: AppLogger.logs,
            builder: (context, snapshot) {
              final List<LogData> logs = snapshot.data ?? const [];
              return ListView.builder(
                controller: scrollController, // Hook controller attached here
                padding: const EdgeInsets.only(bottom: 64),
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  final LogData log = logs[index];
                  final AccentFamily accent = log.type.getColor(context);
                  return Card(
                    margin: EdgeInsets.zero,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    child: ListTile(
                      tileColor: accent.primaryContainer,
                      textColor: accent.onPrimaryContainer,
                      iconColor: accent.onPrimaryContainer,
                      leading: Icon(log.type.icon),
                      title: Text(log.title),
                      subtitle: Text(log.description),
                      trailing: Text(formatDateTime(log.timeStamp)),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
