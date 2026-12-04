import 'dart:math';

import 'package:flutter_test_project/core/extensions/theme_x.dart';
import 'package:flutter_test_project/core/theme/accent_family.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'riverpod_async.g.dart';

@riverpod
class SubmitButtonController extends _$SubmitButtonController {
  @override
  FutureOr<double?> build() => null;

  Future<void> submit() async {
    state = const AsyncLoading();

    final random = Random();
    final double delaySeconds = random.nextDouble() * 3.0;

    state = await AsyncValue.guard(() async {
      await Future.delayed(
        Duration(milliseconds: (delaySeconds * 1000).toInt()),
      );

      if (random.nextDouble() < 0.3) {
        throw Exception(
          'Operation failed after ${delaySeconds.toStringAsFixed(2)}s',
        );
      }

      // Return the double directly! AsyncValue.guard catches errors
      // and wraps this double into AsyncData<double?>.
      return delaySeconds;
    });
  }
}

class RiverpodAsync extends ConsumerWidget {
  const RiverpodAsync({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<double?> submitState = ref.watch(
      submitButtonControllerProvider,
    );
    final isLoading = submitState is AsyncLoading;

    ref.listen(submitButtonControllerProvider, (previous, next) {
      final AccentFamily color = next is AsyncError
          ? context.semanticColors.error
          : context.semanticColors.success;
      if (next is AsyncError) {
        final String errorMessage = next.error.toString().replaceAll(
          'Exception: ',
          '',
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '❌ $errorMessage',
              style: TextStyle(
                color: color.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: color.primaryContainer,
          ),
        );
      } else if (previous is AsyncLoading && next is AsyncData) {
        // next.value is safely typed as double? now!
        final double? duration = next.value;
        if (duration != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '✅ Success! Took ${duration.toStringAsFixed(2)} seconds.',
                style: TextStyle(
                  color: color.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: color.primaryContainer,
            ),
          );
        }
      }
    });
    return Center(
      child: ElevatedButton(
        onPressed: isLoading
            ? null
            : () async {
                await ref
                    .read(submitButtonControllerProvider.notifier)
                    .submit();
              },
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Start Simulation'),
      ),
    );
  }
}
