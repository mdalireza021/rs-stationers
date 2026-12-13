import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../l10n/l10n.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max,
    this.enabled = true,
  });

  final int value;
  final int min;
  final int? max;
  final bool enabled;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final max = this.max;
    // A quantity already outside the limits goes straight back inside them.
    int within(int next) =>
        math.max(min, max == null ? next : math.min(next, max));
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.outlineVariant),
        borderRadius: BorderRadius.circular(Corner.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: context.tr(StringKeys.commonDecreaseQuantity),
            onPressed: enabled && value > min
                ? () => onChanged(within(value - 1))
                : null,
            icon: const Icon(Icons.remove),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 32),
            child: Semantics(
              label: 'Quantity $value',
              excludeSemantics: true,
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: context.texts.titleMedium,
              ),
            ),
          ),
          IconButton(
            tooltip: context.tr(StringKeys.commonIncreaseQuantity),
            onPressed: enabled && (max == null || value < max)
                ? () => onChanged(within(value + 1))
                : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
