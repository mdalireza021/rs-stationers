import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../domain/entities/listing.dart';
import '../../domain/entities/listing_query.dart';
import '../../../../core/l10n/l10n.dart';

Future<ProductSort?> showSortSheet(BuildContext context, ProductSort current) {
  return showModalBottomSheet<ProductSort>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        child: RadioGroup<ProductSort>(
          groupValue: current,
          onChanged: (sort) => Navigator.of(context).pop(sort),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final sort in ProductSort.values)
                // Toggleable, so tapping the current one also closes the sheet.
                RadioListTile(
                  value: sort,
                  toggleable: true,
                  title: Text(sort.label),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Returns the new query, or null when dismissed.
Future<ListingQuery?> showFilterSheet(
  BuildContext context, {
  required ListingFilters filters,
  required ListingQuery query,
}) {
  return showModalBottomSheet<ListingQuery>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _FilterSheet(filters: filters, initial: query),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.filters, required this.initial});

  final ListingFilters filters;
  final ListingQuery initial;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late var _query = widget.initial;

  static Set<T> _toggle<T>(Set<T> set, T value) =>
      set.contains(value) ? ({...set}..remove(value)) : {...set, value};

  @override
  Widget build(BuildContext context) {
    final filters = widget.filters;
    final range = filters.priceRange;
    final min = num.tryParse(range?.min ?? '')?.floor() ?? 0;
    final max = num.tryParse(range?.max ?? '')?.ceil() ?? 0;

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: Space.lg, bottom: Space.sm),
      child: Text(text, style: context.texts.titleMedium),
    );

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (context, controller) => Column(
        children: [
          Expanded(
            child: ListView(
              controller: controller,
              padding: const EdgeInsets.symmetric(horizontal: Space.lg),
              children: [
                Text(
                  context.tr(StringKeys.catalogFilters),
                  style: context.texts.titleLarge,
                ),
                if (range != null && max > min) ...[
                  heading('Price'),
                  Builder(
                    builder: (context) {
                      final values = RangeValues(
                        (_query.priceMin ?? min).clamp(min, max).toDouble(),
                        (_query.priceMax ?? max).clamp(min, max).toDouble(),
                      );
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${values.start.round()}'),
                              Text('${values.end.round()}'),
                            ],
                          ),
                          RangeSlider(
                            min: min.toDouble(),
                            max: max.toDouble(),
                            values: values,
                            onChanged: (next) => setState(() {
                              final low = next.start.round();
                              final high = next.end.round();
                              _query = _query.copyWith(
                                priceMin: low <= min ? null : low,
                                priceMax: high >= max ? null : high,
                              );
                            }),
                          ),
                        ],
                      );
                    },
                  ),
                ],
                if (filters.brands.isNotEmpty) ...[
                  heading('Brand'),
                  Wrap(
                    spacing: Space.sm,
                    children: [
                      for (final brand in filters.brands)
                        FilterChip(
                          label: Text(brand.name),
                          selected: _query.brandIds.contains(brand.brandId),
                          onSelected: (_) => setState(
                            () => _query = _query.copyWith(
                              brandIds: _toggle(_query.brandIds, brand.brandId),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                for (final attribute in filters.attributes) ...[
                  heading(
                    [
                      attribute.name,
                      if (attribute.unit != null) '(${attribute.unit})',
                    ].join(' '),
                  ),
                  Wrap(
                    spacing: Space.sm,
                    children: [
                      for (final value in attribute.values)
                        FilterChip(
                          label: Text(value.label),
                          selected: _query.attributes.contains(
                            '${attribute.key}:${value.value}',
                          ),
                          onSelected: (_) => setState(
                            () => _query = _query.copyWith(
                              attributes: _toggle(
                                _query.attributes,
                                '${attribute.key}:${value.value}',
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: Space.xl),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(Space.lg),
              child: Row(
                spacing: Space.md,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).pop(ListingQuery(sort: _query.sort)),
                      child: Text(context.tr(StringKeys.catalogClearAll)),
                    ),
                  ),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(_query),
                      child: Text(context.tr(StringKeys.catalogShowResults)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
