import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'empty_state.dart';
import 'error_state.dart';
import 'loading_state.dart';

/// Turns a Riverpod [AsyncValue] into loading / error / empty / data UI,
/// so every screen handles all states the same way.
///
/// ```dart
/// final medicines = ref.watch(medicinesControllerProvider);
///
/// AsyncValueView<List<Medicine>>(
///   value: medicines,
///   onRetry: () => ref.invalidate(medicinesControllerProvider),
///   isEmpty: (list) => list.isEmpty,
///   empty: const EmptyState(title: 'No medicines yet'),
///   data: (list) => ListView(...),
/// )
/// ```
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
    this.isEmpty,
    this.empty,
    this.loading,
    this.errorTitle,
    this.errorMessage,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  /// Return true when [data] should be shown as the empty state.
  final bool Function(T data)? isEmpty;
  final Widget? empty;
  final Widget? loading;
  final String? errorTitle;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: (d) {
        if (empty != null && (isEmpty?.call(d) ?? false)) return empty!;
        return data(d);
      },
      loading: () => loading ?? const LoadingState(),
      error: (error, _) => ErrorState(
        title: errorTitle ?? 'Something went wrong',
        message: errorMessage ?? 'We could not load this. Please try again.',
        onRetry: onRetry,
      ),
    );
  }
}
