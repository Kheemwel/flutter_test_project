// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logs_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LogsNotifier)
final logsProvider = LogsNotifierProvider._();

final class LogsNotifierProvider
    extends $NotifierProvider<LogsNotifier, List<LogData>> {
  LogsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logsNotifierHash();

  @$internal
  @override
  LogsNotifier create() => LogsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<LogData> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<LogData>>(value),
    );
  }
}

String _$logsNotifierHash() => r'82aaa1e34ceee71777218d400b8df8099f6e5de4';

abstract class _$LogsNotifier extends $Notifier<List<LogData>> {
  List<LogData> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<LogData>, List<LogData>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<LogData>, List<LogData>>,
              List<LogData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
