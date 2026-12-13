import 'package:material_ui/material_ui.dart';

import '../error/failure_mapper.dart';
import '../error/failures.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../l10n/l10n.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator(
      semanticsLabel: context.tr(StringKeys.commonLoading),
    ),
  );
}

/// A centred message that stays scrollable, so it fits small screens and large
/// text, and works under pull-to-refresh.
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  final String title;
  final String? message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(Space.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(Space.xl),
              decoration: BoxDecoration(
                color: context.colors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 40,
                color: context.colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: Space.xl),
            Text(
              title,
              style: context.texts.titleLarge,
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: Space.sm),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: context.texts.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (action != null) ...[const SizedBox(height: Space.xl), action!],
          ],
        ),
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final failure = mapToFailure(error);
    final offline = failure is NetworkFailure;
    return EmptyView(
      icon: offline ? Icons.wifi_off_rounded : Icons.error_outline,
      title: offline
          ? context.tr(StringKeys.commonYouAreOffline)
          : context.tr(StringKeys.commonCouldNotLoad),
      message: failure.message,
      action: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: Text(context.tr(StringKeys.commonTryAgain)),
      ),
    );
  }
}
