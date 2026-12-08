import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';

/// A status exactly as the server names it, with spaces between its words.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final String status;

  static String label(String status) {
    final words = status.replaceAllMapped(
      RegExp('(?<=[a-z])([A-Z])'),
      (match) => ' ${match[1]!.toLowerCase()}',
    );
    return words;
  }

  @override
  Widget build(BuildContext context) {
    final lower = status.toLowerCase();
    final (background, foreground) = lower.contains('cancel')
        ? (context.colors.errorContainer, context.colors.onErrorContainer)
        : lower == 'delivered' || lower == 'complete' || lower == 'paid'
        ? (context.store.successContainer, context.store.success)
        : (
            context.colors.secondaryContainer,
            context.colors.onSecondaryContainer,
          );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.sm,
        vertical: Space.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(Corner.sm),
      ),
      child: Text(
        label(status),
        style: context.texts.labelMedium?.copyWith(color: foreground),
      ),
    );
  }
}
