import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'state_views.dart';

/// Loading, error with retry, or data. Data already on screen stays there
/// while it refreshes.
///
/// A reload (something it depends on changed, usually who is shopping) shows
/// loading again, unless [keepDataOnReload] is set.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.onRetry,
    required this.data,
    this.loading = const LoadingView(),
    this.keepDataOnReload = false,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) data;
  final Widget loading;
  final bool keepDataOnReload;

  @override
  Widget build(BuildContext context) => value.when(
    skipLoadingOnReload: keepDataOnReload,
    // A retry after an error shows progress again.
    skipLoadingOnRefresh: !value.hasError,
    loading: () => loading,
    error: (error, _) => ErrorView(error: error, onRetry: onRetry),
    data: data,
  );
}

extension CurrentValue<T> on AsyncValue<T> {
  /// The value, unless it may belong to whoever was shopping before.
  T? get current => isReloading || hasError ? null : value;
}
