import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/address.dart';
import '../providers/address_providers.dart';
import 'region_field.dart';

/// Holds what is typed into [AddressFields].
class AddressFieldsController {
  AddressFieldsController([Address address = const Address()])
    : id = address.id,
      districtId = address.districtId,
      cityId = address.cityId,
      firstName = TextEditingController(text: address.firstName),
      lastName = TextEditingController(text: address.lastName),
      phone = TextEditingController(text: address.phone),
      email = TextEditingController(text: address.email),
      street = TextEditingController(text: address.streetAddress),
      area = TextEditingController(text: address.area),
      zip = TextEditingController(text: address.zipPostalCode);

  final int? id;
  int? districtId;
  int? cityId;
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController street;
  final TextEditingController area;
  final TextEditingController zip;

  Address build() {
    String? clean(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    return Address(
      id: id,
      firstName: clean(firstName),
      lastName: clean(lastName),
      phone: clean(phone),
      email: clean(email),
      districtId: districtId,
      cityId: cityId,
      streetAddress: clean(street),
      area: clean(area),
      zipPostalCode: clean(zip),
    );
  }

  void dispose() {
    for (final c in [firstName, lastName, phone, email, street, area, zip]) {
      c.dispose();
    }
  }
}

/// The delivery address form, for the address book and guest checkout. Place it
/// inside a [Form].
class AddressFields extends ConsumerStatefulWidget {
  const AddressFields({super.key, required this.controller, this.onChanged});

  final AddressFieldsController controller;

  /// Called when the district or city changes.
  final VoidCallback? onChanged;

  @override
  ConsumerState<AddressFields> createState() => _AddressFieldsState();
}

class _AddressFieldsState extends ConsumerState<AddressFields> {
  Widget _text(
    TextEditingController controller,
    String label, {
    FormFieldValidator<String>? validator,
    TextInputType? keyboard,
    Iterable<String>? hints,
    int? maxLines = 1,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboard,
    autofillHints: hints,
    maxLines: maxLines,
    textInputAction: TextInputAction.next,
    validator: validator,
    decoration: InputDecoration(labelText: label),
  );

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final districts = ref.watch(districtsProvider);
    final district = c.districtId;
    final cities = district == null
        ? null
        : ref.watch(citiesProvider(district));
    final cityList = cities?.value ?? const <Region>[];
    final error = districts.error ?? cities?.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.lg,
      children: [
        _text(
          c.firstName,
          'First name',
          validator: (v) => Validators.required(v, 'First name'),
          hints: const [AutofillHints.givenName],
        ),
        _text(
          c.lastName,
          'Last name',
          validator: (v) => Validators.required(v, 'Last name'),
          hints: const [AutofillHints.familyName],
        ),
        _text(
          c.phone,
          'Phone',
          validator: Validators.phone,
          keyboard: TextInputType.phone,
          hints: const [AutofillHints.telephoneNumber],
        ),
        _text(
          c.email,
          'Email (optional)',
          validator: Validators.optionalEmail,
          keyboard: TextInputType.emailAddress,
          hints: const [AutofillHints.email],
        ),
        RegionField(
          label: 'District',
          regions: districts.value ?? const [],
          value: c.districtId,
          enabled: districts.hasValue,
          validator: () => c.districtId == null ? 'District is required' : null,
          onChanged: (id) {
            if (id == c.districtId) return;
            setState(() {
              c.districtId = id;
              c.cityId = null;
            });
            widget.onChanged?.call();
          },
        ),
        // Some districts have no cities to choose from.
        // Kept when they failed to load, so the address is not saved without one.
        if (district != null &&
            (cities!.isLoading || cities.hasError || cityList.isNotEmpty))
          RegionField(
            label: 'City',
            regions: cityList,
            value: c.cityId,
            enabled: cityList.isNotEmpty,
            helper: cities.isLoading ? 'Loading cities…' : null,
            validator: () => c.cityId != null
                ? null
                : cities.hasError
                ? 'Cities did not load. Retry below.'
                : 'City is required',
            onChanged: (id) {
              setState(() => c.cityId = id);
              widget.onChanged?.call();
            },
          ),
        if (error != null)
          TextButton.icon(
            onPressed: () {
              ref.invalidate(districtsProvider);
              if (district != null) ref.invalidate(citiesProvider(district));
            },
            icon: const Icon(Icons.refresh),
            label: Text('${mapToFailure(error).message} Retry'),
          ),
        _text(
          c.street,
          'Street address',
          validator: (v) => Validators.required(v, 'Street address'),
          hints: const [AutofillHints.streetAddressLine1],
          maxLines: null,
        ),
        _text(c.area, 'Area (optional)'),
        _text(
          c.zip,
          'Postal code (optional)',
          keyboard: TextInputType.number,
          hints: const [AutofillHints.postalCode],
        ),
      ],
    );
  }
}
