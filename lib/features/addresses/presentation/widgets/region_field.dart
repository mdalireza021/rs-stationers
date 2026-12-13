import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../domain/entities/address.dart';
import '../../../../core/l10n/l10n.dart';

/// A form field that opens a searchable list, for the 64 districts and their
/// cities.
class RegionField extends StatelessWidget {
  const RegionField({
    super.key,
    required this.label,
    required this.regions,
    required this.value,
    required this.onChanged,
    this.validator,
    this.helper,
    this.enabled = true,
  });

  final String label;
  final List<Region> regions;
  final int? value;
  final ValueChanged<int> onChanged;
  final String? Function()? validator;
  final String? helper;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final name = regions.where((r) => r.id == value).firstOrNull?.name;
    return TextFormField(
      // The text follows the value.
      key: ValueKey('$label-$value-${name ?? ''}'),
      initialValue: name ?? '',
      readOnly: true,
      enabled: enabled,
      validator: validator == null ? null : (_) => validator!(),
      onTap: () async {
        final picked = await showModalBottomSheet<int>(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) => _RegionSheet(label: label, regions: regions),
        );
        if (picked != null) onChanged(picked);
      },
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
    );
  }
}

class _RegionSheet extends StatefulWidget {
  const _RegionSheet({required this.label, required this.regions});

  final String label;
  final List<Region> regions;

  @override
  State<_RegionSheet> createState() => _RegionSheetState();
}

class _RegionSheetState extends State<_RegionSheet> {
  var _filter = '';

  @override
  Widget build(BuildContext context) {
    final matches = [
      for (final region in widget.regions)
        if (region.name.toLowerCase().contains(_filter.toLowerCase())) region,
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (context, controller) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.lg),
              child: TextField(
                decoration: InputDecoration(
                  hintText: context.tr(StringKeys.commonSearchNamed, {
                    'name': widget.label.toLowerCase(),
                  }),
                  prefixIcon: const Icon(Icons.search),
                ),
                onChanged: (text) => setState(() => _filter = text.trim()),
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: matches.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(matches[index].name),
                  onTap: () => Navigator.of(context).pop(matches[index].id),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
