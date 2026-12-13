import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/address.dart';
import '../providers/address_providers.dart';
import 'region_field.dart';
import '../../../../core/l10n/l10n.dart';

/// Holds what is typed into [AddressFields].
class AddressFieldsController {
  AddressFieldsController(this._initial)
    : addressType = _initial.addressType,
      isDefaultAddress = _initial.isDefaultAddress,
      districtId = _initial.districtId,
      districtName = _initial.districtName,
      areaId = _initial.areaId,
      areaName = _initial.areaName,
      fullName = TextEditingController(text: _initial.fullName),
      phone = TextEditingController(text: _initial.phone),
      email = TextEditingController(text: _initial.email),
      street = TextEditingController(text: _initial.streetAddress),
      zip = TextEditingController(text: _initial.zipPostalCode);

  final Address _initial;
  int addressType;
  bool isDefaultAddress;
  int? districtId;
  String? districtName;
  int? areaId;
  String? areaName;
  final TextEditingController fullName;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController street;
  final TextEditingController zip;

  Address build() {
    String? clean(String text) => text.trim().isEmpty ? null : text.trim();
    return _initial.copyWith(
      addressType: addressType,
      isDefaultAddress: isDefaultAddress,
      fullName: clean(fullName.text),
      phone: clean(Validators.cleanPhone(phone.text)),
      email: clean(email.text),
      districtId: districtId,
      districtName: districtName,
      areaId: areaId,
      areaName: areaName,
      streetAddress: clean(street.text),
      zipPostalCode: clean(zip.text),
    );
  }

  void dispose() {
    for (final c in [fullName, phone, email, street, zip]) {
      c.dispose();
    }
  }
}

/// The delivery address form, for the address book and guest checkout. Place it
/// inside a [Form].
class AddressFields extends ConsumerStatefulWidget {
  const AddressFields({
    super.key,
    required this.controller,
    required this.form,
    this.showDefault = false,
  });

  final AddressFieldsController controller;

  /// The districts, and which fields to show and require.
  final AddressForm form;

  /// Offers to make this the default; only the address book has one.
  final bool showDefault;

  @override
  ConsumerState<AddressFields> createState() => _AddressFieldsState();
}

class _AddressFieldsState extends ConsumerState<AddressFields> {
  /// Whether it already was the default, which cannot be switched off here.
  late final _wasDefault = widget.form.address.isDefaultAddress;

  Widget _text(
    TextEditingController controller,
    String label, {
    bool optional = false,
    FormFieldValidator<String>? validator,
    TextInputType? keyboard,
    Iterable<String>? hints,
    int? maxLines = 1,
    int? maxLength,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboard,
    autofillHints: hints,
    maxLines: maxLines,
    inputFormatters: [
      if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
    ],
    textInputAction: TextInputAction.next,
    validator: validator,
    decoration: InputDecoration(
      labelText: optional
          ? context.tr(StringKeys.commonOptional, {'label': label})
          : label,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final form = widget.form;
    // A saved district may no longer be offered.
    final district = form.districts.any((d) => d.id == c.districtId)
        ? c.districtId
        : null;
    final areas = district == null ? null : ref.watch(areasProvider(district));
    final areaList = areas?.value ?? const <Region>[];
    // Some districts have no areas to choose from.
    if (areas != null &&
        !areas.isLoading &&
        !areas.hasError &&
        areaList.isEmpty) {
      c.areaId = null;
      c.areaName = null;
    }
    final error = areas?.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.lg,
      children: [
        SegmentedButton<int>(
          segments: [
            for (final type in Address.types.entries)
              ButtonSegment(
                value: type.key,
                label: Text(context.tr(type.value)),
              ),
          ],
          selected: {c.addressType},
          onSelectionChanged: (value) =>
              setState(() => c.addressType = value.single),
        ),
        _text(
          c.fullName,
          context.tr(StringKeys.addressesFullName),
          validator: (v) =>
              Validators.required(v, context.tr(StringKeys.addressesFullName)),
          hints: const [AutofillHints.name],
          maxLength: 200,
        ),
        if (form.phoneEnabled)
          _text(
            c.phone,
            'Phone',
            optional: !form.phoneRequired,
            validator: form.phoneRequired
                ? Validators.phone
                : Validators.optionalPhone,
            keyboard: TextInputType.phone,
            hints: const [AutofillHints.telephoneNumber],
          ),
        if (form.emailEnabled)
          _text(
            c.email,
            'Email',
            optional: !form.emailRequired,
            validator: form.emailRequired
                ? Validators.email
                : Validators.optionalEmail,
            keyboard: TextInputType.emailAddress,
            hints: const [AutofillHints.email],
          ),
        RegionField(
          label: context.tr(StringKeys.addressesDistrict),
          regions: form.districts,
          value: c.districtId,
          validator: () => district == null
              ? context.tr(StringKeys.addressesDistrictRequired)
              : null,
          onChanged: (id) {
            if (id == c.districtId) return;
            setState(() {
              c.districtId = id;
              c.districtName = form.districts
                  .firstWhere((d) => d.id == id)
                  .name;
              c.areaId = null;
              c.areaName = null;
            });
          },
        ),
        // Kept when they failed to load, so the address is not saved without one.
        if (areas != null &&
            (areas.isLoading || areas.hasError || areaList.isNotEmpty))
          RegionField(
            label: context.tr(StringKeys.addressesArea),
            regions: areaList,
            value: c.areaId,
            enabled: areaList.isNotEmpty,
            helper: areas.isLoading
                ? context.tr(StringKeys.addressesLoadingAreas)
                : null,
            validator: () => areaList.any((a) => a.id == c.areaId)
                ? null
                : areas.hasError
                ? context.tr(StringKeys.addressesAreasFailed)
                : context.tr(StringKeys.addressesAreaRequired),
            onChanged: (id) => setState(() {
              c.areaId = id;
              c.areaName = areaList.firstWhere((a) => a.id == id).name;
            }),
          ),
        if (error != null)
          TextButton.icon(
            onPressed: () => ref.invalidate(areasProvider(district!)),
            icon: const Icon(Icons.refresh),
            label: Text('${mapToFailure(error).message} Retry'),
          ),
        _text(
          c.street,
          context.tr(StringKeys.addressesStreet),
          optional: !form.streetAddressRequired,
          validator: form.streetAddressRequired
              ? (v) => Validators.required(
                  v,
                  context.tr(StringKeys.addressesStreet),
                )
              : null,
          hints: const [AutofillHints.streetAddressLine1],
          maxLines: null,
          maxLength: 255,
        ),
        if (form.zipEnabled)
          _text(
            c.zip,
            context.tr(StringKeys.addressesPostalCode),
            optional: !form.zipRequired,
            validator: form.zipRequired
                ? (v) => Validators.required(
                    v,
                    context.tr(StringKeys.addressesPostalCode),
                  )
                : null,
            keyboard: TextInputType.number,
            hints: const [AutofillHints.postalCode],
            maxLength: 20,
          ),
        if (widget.showDefault)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.tr(StringKeys.addressesDefault)),
            subtitle: _wasDefault
                ? Text(context.tr(StringKeys.addressesDefaultHint))
                : null,
            value: c.isDefaultAddress,
            onChanged: _wasDefault
                ? null
                : (value) => setState(() => c.isDefaultAddress = value),
          ),
      ],
    );
  }
}
