import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/date_format.dart';
import '../../domain/entities/order.dart';
import '../../../../core/l10n/l10n.dart';

/// The steps of an order, in the order the server lists them.
class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key, required this.steps});

  final List<OrderStatusStep> steps;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [for (final step in steps) _row(context, step)],
  );

  Widget _row(BuildContext context, OrderStatusStep step) {
    // Older orders have completed steps without a date.
    final date = step.date;
    final cancelled = step.status == context.tr(StringKeys.ordersCancelled);
    final (icon, color) = cancelled
        ? (Icons.cancel, context.colors.error)
        : step.isCompleted
        ? (Icons.check_circle, context.store.success)
        : (Icons.radio_button_unchecked, context.colors.outline);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Space.md,
          children: [
            Icon(
              icon,
              size: 20,
              color: color,
              semanticLabel: step.isCompleted
                  ? context.tr(StringKeys.commonDone)
                  : context.tr(StringKeys.ordersNotYet),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(step.statusName, style: context.texts.titleSmall),
                  if (date != null)
                    Text(
                      formatDhakaDateTime(date),
                      style: context.texts.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
