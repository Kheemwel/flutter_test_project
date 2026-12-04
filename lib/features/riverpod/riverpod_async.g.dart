// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'riverpod_async.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SubmitButtonController)
final submitButtonControllerProvider = SubmitButtonControllerProvider._();

final class SubmitButtonControllerProvider
    extends $AsyncNotifierProvider<SubmitButtonController, double?> {
  SubmitButtonControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitButtonControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitButtonControllerHash();

  @$internal
  @override
  SubmitButtonController create() => SubmitButtonController();
}

String _$submitButtonControllerHash() =>
    r'830ab1da7b0d2fd60aa49cf8ccc873b3e42d71ad';

abstract class _$SubmitButtonController extends $AsyncNotifier<double?> {
  FutureOr<double?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<double?>, double?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<double?>, double?>,
              AsyncValue<double?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
