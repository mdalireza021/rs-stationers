import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/customer_form.dart';
import '../../../../core/l10n/l10n.dart';

/// Holds what the shopper types into the profile fields.
class ProfileFieldsController {
  ProfileFieldsController(this.form)
    : firstName = TextEditingController(text: form.text('FirstName')),
      lastName = TextEditingController(text: form.text('LastName')),
      email = TextEditingController(text: form.text('Email')),
      phone = TextEditingController(text: form.text('Phone')),
      street = TextEditingController(text: form.text('StreetAddress')),
      area = TextEditingController(text: form.text('Area')),
      zip = TextEditingController(text: form.text('ZipPostalCode')),
      gender = form.text('Gender'),
      dateOfBirth = form.dateOfBirth,
      newsletter = form.flag('Newsletter');

  final CustomerForm form;
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController email;
  final TextEditingController phone;
  final TextEditingController street;
  final TextEditingController area;
  final TextEditingController zip;
  String gender;
  DateTime? dateOfBirth;
  bool newsletter;

  bool get emailChanged =>
      email.text.trim().toLowerCase() != form.text('Email').toLowerCase();

  /// The form with the typed values.
  CustomerForm build() {
    String? clean(String value) => value.trim().isEmpty ? null : value.trim();
    return form.copyWith({
      'FirstName': clean(firstName.text),
      'LastName': clean(lastName.text),
      'Email': clean(email.text),
      'Phone': clean(phone.text),
      'StreetAddress': clean(street.text),
      'Area': clean(area.text),
      'ZipPostalCode': clean(zip.text),
      'Gender': clean(gender),
      'DateOfBirth': dateOfBirth == null
          ? null
          : CustomerForm.formatDate(dateOfBirth!),
      'Newsletter': newsletter,
    });
  }

  void dispose() {
    for (final c in [firstName, lastName, email, phone, street, area, zip]) {
      c.dispose();
    }
  }
}

/// The fields the store enables, for registration and the profile.
class ProfileFields extends StatefulWidget {
  const ProfileFields({
    super.key,
    required this.controller,
    this.showAddress = false,
  });

  final ProfileFieldsController controller;

  /// Optional address fields; the required ones always show.
  final bool showAddress;

  @override
  State<ProfileFields> createState() => _ProfileFieldsState();
}

class _ProfileFieldsState extends State<ProfileFields> {
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.controller.dateOfBirth ?? DateTime(now.year - 20),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => widget.controller.dateOfBirth = picked);
    }
  }

  Widget _text(
    TextEditingController controller,
    String label, {
    FormFieldValidator<String>? validator,
    TextInputType? keyboard,
    Iterable<String>? hints,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboard,
    autofillHints: hints,
    textInputAction: TextInputAction.next,
    validator: validator,
    decoration: InputDecoration(labelText: label),
  );

  Widget _address(
    TextEditingController controller,
    String label,
    String property,
  ) {
    final form = widget.controller.form;
    final required = form.flag('${property}Required');
    if (!form.flag('${property}Enabled') || !(required || widget.showAddress)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.lg),
      child: _text(
        controller,
        required
            ? label
            : context.tr(StringKeys.commonOptional, {'label': label}),
        validator: required ? (v) => Validators.required(v, label) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final form = c.form;
    final dob = c.dateOfBirth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          spacing: Space.lg,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _text(
              c.firstName,
              context.tr(StringKeys.authFirstName),
              validator: (v) =>
                  Validators.required(v, context.tr(StringKeys.authFirstName)),
              hints: const [AutofillHints.givenName],
            ),
            _text(
              c.lastName,
              context.tr(StringKeys.authLastName),
              validator: (v) =>
                  Validators.required(v, context.tr(StringKeys.authLastName)),
              hints: const [AutofillHints.familyName],
            ),
            _text(
              c.email,
              'Email',
              validator: Validators.email,
              keyboard: TextInputType.emailAddress,
              hints: const [AutofillHints.email],
            ),
            _text(
              c.phone,
              'Phone',
              validator: Validators.phone,
              keyboard: TextInputType.phone,
              hints: const [AutofillHints.telephoneNumber],
            ),
            if (form.flag('GenderEnabled'))
              DropdownButtonFormField<String>(
                initialValue: const ['M', 'F'].contains(c.gender)
                    ? c.gender
                    : '',
                decoration: InputDecoration(
                  labelText: context.tr(StringKeys.authGender),
                ),
                items: [
                  DropdownMenuItem(
                    value: '',
                    child: Text(context.tr(StringKeys.authGenderNone)),
                  ),
                  DropdownMenuItem(
                    value: 'F',
                    child: Text(context.tr(StringKeys.authFemale)),
                  ),
                  DropdownMenuItem(
                    value: 'M',
                    child: Text(context.tr(StringKeys.authMale)),
                  ),
                ],
                onChanged: (value) => c.gender = value ?? '',
              ),
            if (form.flag('DateOfBirthEnabled'))
              TextFormField(
                key: ValueKey(dob),
                readOnly: true,
                onTap: _pickDate,
                initialValue: dob == null
                    ? ''
                    // Date only; the time part is dropped.
                    : formatDhakaDateTime(
                        DateTime.utc(dob.year, dob.month, dob.day),
                      ).split(',').first,
                validator: form.flag('DateOfBirthRequired')
                    ? (_) => dob == null
                          ? context.tr(StringKeys.authDateOfBirthRequired)
                          : null
                    : null,
                decoration: InputDecoration(
                  labelText: context.tr(StringKeys.authDateOfBirth),
                  suffixIcon: Icon(Icons.calendar_today_outlined),
                ),
              ),
          ],
        ),
        const SizedBox(height: Space.lg),
        _address(
          c.street,
          context.tr(StringKeys.addressesStreet),
          'StreetAddress',
        ),
        _address(c.area, 'Area', 'Area'),
        _address(
          c.zip,
          context.tr(StringKeys.addressesPostalCode),
          'ZipPostalCode',
        ),
        if (form.flag('NewsletterEnabled'))
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.tr(StringKeys.authNewsletter)),
            value: c.newsletter,
            onChanged: (value) => setState(() => c.newsletter = value),
          ),
      ],
    );
  }
}
