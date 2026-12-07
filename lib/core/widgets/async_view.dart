import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'state_views.dart';

/// Loading, error with retry, or data. Data already on screen stays there
/// while it refreshes.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.onRetry,
    required this.data,
    this.loading = const LoadingView(),
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) data;
  final Widget loading;

  @override
  Widget build(BuildContext context) => value.when(
    skipLoadingOnReload: true,
    // A retry after an error shows progress again.
    skipLoadingOnRefresh: !value.hasError,
    loading: () => loading,
    error: (error, _) => ErrorView(error: error, onRetry: onRetry),
    data: data,
  );
}
