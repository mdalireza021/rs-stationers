import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../domain/entities/product_details.dart';

/// One product option, as colour swatches when every value has a colour and as
/// chips otherwise.
class AttributePicker extends StatelessWidget {
  const AttributePicker({
    super.key,
    required this.option,
    required this.selected,
    required this.available,
    required this.onSelect,
  });

  final ProductOption option;
  final int? selected;

  /// Whether any variant has this value.
  final bool Function(int optionId) available;
  final void Function(int optionId) onSelect;

  static Color? _color(String? rgb) {
    final hex = rgb?.replaceFirst('#', '');
    if (hex == null || hex.length != 6) return null;
    final value = int.tryParse(hex, radix: 16);
    return value == null ? null : Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    final chosen = option.values
        .where((v) => v.optionId == selected)
        .map((v) => v.value)
        .firstOrNull;
    final swatches = option.values.every((v) => _color(v.swatchHex) != null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: option.name,
            style: context.texts.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            children: [
              if (chosen != null)
                TextSpan(
                  text: ':  $chosen',
                  style: context.texts.bodyMedium?.copyWith(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final value in option.values)
              if (swatches && available(value.optionId))
                _Swatch(
                  color: _color(value.swatchHex)!,
                  label: value.value,
                  selected: value.optionId == selected,
                  onTap: () => onSelect(value.optionId),
                )
              else
                ChoiceChip(
                  label: Text(value.value),
                  showCheckmark: false,
                  shape: const StadiumBorder(),
                  selected: value.optionId == selected,
                  onSelected: available(value.optionId)
                      ? (_) => onSelect(value.optionId)
                      : null,
                ),
          ],
        ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: 28,
          child: Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? context.colors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(color: context.colors.outlineVariant),
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      size: 20,
                      color:
                          ThemeData.estimateBrightnessForColor(color) ==
                              Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
