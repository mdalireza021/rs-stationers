/// The server's profile form, used to register and to edit the profile.
///
/// Every documented property must be sent back, and an unknown one is refused,
/// so the form is kept as the server sent it and only values are replaced.
class CustomerForm {
  const CustomerForm(this.values);

  final Map<String, dynamic> values;

  static const properties = [
    'Email',
    'GenderEnabled',
    'Gender',
    'FullNameEnabled',
    'FullName',
    'FullNameRequired',
    'DateOfBirthEnabled',
    'DateOfBirth',
    'DateOfBirthRequired',
    'StreetAddressEnabled',
    'StreetAddressRequired',
    'StreetAddress',
    'ZipPostalCodeEnabled',
    'ZipPostalCodeRequired',
    'ZipPostalCode',
    'AreaEnabled',
    'AreaRequired',
    'Area',
    'DistrictEnabled',
    'DistrictRequired',
    'DistrictId',
    'AvailableDistrict',
    'CityEnabled',
    'CityRequired',
    'CityId',
    'AvailableCitys',
    'PhoneEnabled',
    'PhoneRequired',
    'Phone',
    'NewsletterEnabled',
    'Newsletter',
  ];

  /// Read-only: never sent back, so it is not in [properties].
  String? get avatarUrl {
    final value = values['AvatarUrl'];
    return value is String && value.isNotEmpty ? value : null;
  }

  String text(String property) => values[property] as String? ?? '';

  bool flag(String property) => values[property] == true;

  DateTime? get dateOfBirth {
    final value = values['DateOfBirth'];
    // The calendar date as written, whatever the offset.
    return value is String && value.length >= 10
        ? DateTime.tryParse(value.substring(0, 10))
        : null;
  }

  static String formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}T00:00:00+06:00';

  CustomerForm copyWith(Map<String, dynamic> changes) =>
      CustomerForm({...values, ...changes});

  /// The request body. [password] is the new password when registering, or the
  /// current one when changing the email.
  Map<String, dynamic> toBody({String? password}) => {
    for (final property in properties) property: values[property],
    'Password': password,
  };
}
