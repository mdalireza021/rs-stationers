import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../domain/entities/product_details.dart';

/// One product option: chips, colour swatches, checkboxes or a dropdown.
class AttributePicker extends StatelessWidget {
  const AttributePicker({
    super.key,
    required this.attribute,
    required this.selected,
    required this.missing,
    required this.onSelect,
  });

  final ProductAttribute attribute;
  final Set<int> selected;
  final bool missing;
  final void Function(int valueId) onSelect;

  static const _none = -1;

  static String _label(AttributeValue value) {
    final adjustment = value.formattedPriceAdjustment;
    return adjustment == null ? value.name : '${value.name} ($adjustment)';
  }

  static Color? _color(String? rgb) {
    final hex = rgb?.replaceFirst('#', '');
    if (hex == null || hex.length != 6) return null;
    final value = int.tryParse(hex, radix: 16);
    return value == null ? null : Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    final chosen = attribute.values
        .where((v) => selected.contains(v.id))
        .map((v) => v.name)
        .join(', ');

    final control = switch (attribute.controlType) {
      'DropdownList' => DropdownButtonFormField<int>(
        key: ValueKey(selected.firstOrNull),
        initialValue: selected.firstOrNull,
        isExpanded: true,
        hint: const Text('Select'),
        items: [
          if (!attribute.isRequired && selected.isNotEmpty)
            const DropdownMenuItem(value: _none, child: Text('None')),
          for (final value in attribute.values)
            DropdownMenuItem(value: value.id, child: Text(_label(value))),
        ],
        onChanged: (id) {
          if (id == null) return;
          // Choosing the selected value again takes it back.
          onSelect(id == _none ? selected.first : id);
        },
      ),
      'ColorSquares' => Wrap(
        spacing: Space.sm,
        runSpacing: Space.sm,
        children: [
          for (final value in attribute.values)
            _Swatch(
              color: _color(value.colorRgb) ?? context.colors.outline,
              label: _label(value),
              selected: selected.contains(value.id),
              onTap: () => onSelect(value.id),
            ),
        ],
      ),
      _ => Wrap(
        spacing: Space.sm,
        children: [
          for (final value in attribute.values)
            attribute.isMultiple
                ? FilterChip(
                    label: Text(_label(value)),
                    selected: selected.contains(value.id),
                    onSelected: (_) => onSelect(value.id),
                  )
                : ChoiceChip(
                    label: Text(_label(value)),
                    selected: selected.contains(value.id),
                    onSelected: (_) => onSelect(value.id),
                  ),
        ],
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: attribute.name,
            style: context.texts.titleSmall,
            children: [
              if (chosen.isNotEmpty)
                TextSpan(text: ':  $chosen', style: context.texts.bodyMedium),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        control,
        if (missing)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: Text(
              'Please choose an option',
              style: context.texts.bodySmall?.copyWith(
                color: context.colors.error,
              ),
            ),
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
