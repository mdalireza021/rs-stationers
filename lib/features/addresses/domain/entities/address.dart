import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/l10n/string_keys.dart';
import '../../../../core/l10n/app_strings.dart';

part 'address.freezed.dart';
part 'address.g.dart';

/// A saved or typed address, also as orders show it.
@freezed
abstract class Address with _$Address {
  const Address._();

  const factory Address({
    int? id,
    @Default(false) bool isDefaultAddress,
    @Default(1) int addressType,
    String? fullName,
    String? email,
    String? phone,
    int? countryId,
    String? countryName,
    int? districtId,
    String? districtName,
    int? areaId,
    String? areaName,
    String? streetAddress,
    String? zipPostalCode,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  /// The label key of each address type.
  static const types = {
    1: StringKeys.addressesTypeHome,
    2: StringKeys.addressesTypeOffice,
    3: StringKeys.addressesTypeOther,
  };

  String get typeLabel => tr(types[addressType] ?? types[3]!);

  /// The request body: every writable property, nothing else.
  Map<String, dynamic> toBody() => {
    'IsDefaultAddress': isDefaultAddress,
    'AddressType': addressType,
    'FullName': fullName,
    'Email': email,
    'Phone': phone,
    'CountryId': ?countryId,
    'DistrictId': districtId,
    'AreaId': areaId,
    'StreetAddress': streetAddress,
    'ZipPostalCode': zipPostalCode,
  };

  /// Street, then area, district and postal code.
  String get lines => [
    streetAddress ?? '',
    [areaName, districtName, zipPostalCode].nonNulls.join(', '),
  ].where((line) => line.isNotEmpty).join('\n');
}

/// An address with the store's current rules for editing it.
class AddressForm {
  const AddressForm({
    required this.address,
    required this.districts,
    required this.emailEnabled,
    required this.emailRequired,
    required this.phoneEnabled,
    required this.phoneRequired,
    required this.streetAddressRequired,
    required this.zipEnabled,
    required this.zipRequired,
  });

  factory AddressForm.fromJson(Map<String, dynamic> json) {
    bool flag(String name) => json[name] as bool? ?? false;
    final address = Address.fromJson(json);
    return AddressForm(
      // The blank form has the id 0.
      address: address.id == 0 ? address.copyWith(id: null) : address,
      districts: Region.fromOptions(json['AvailableDistricts']),
      emailEnabled: flag('EmailEnabled'),
      emailRequired: flag('EmailRequired'),
      phoneEnabled: flag('PhoneEnabled'),
      phoneRequired: flag('PhoneRequired'),
      streetAddressRequired: flag('StreetAddressRequired'),
      zipEnabled: flag('ZipPostalCodeEnabled'),
      zipRequired: flag('ZipPostalCodeRequired'),
    );
  }

  final Address address;
  final List<Region> districts;
  final bool emailEnabled;
  final bool emailRequired;
  final bool phoneEnabled;
  final bool phoneRequired;
  final bool streetAddressRequired;
  final bool zipEnabled;
  final bool zipRequired;
}

@freezed
abstract class AddressBook with _$AddressBook {
  const AddressBook._();

  const factory AddressBook({
    @Default(<Address>[]) List<Address> addresses,
    @Default(10) int maxAddresses,
  }) = _AddressBook;

  factory AddressBook.fromJson(Map<String, dynamic> json) =>
      _$AddressBookFromJson(json);

  bool get isFull => addresses.length >= maxAddresses;
}

/// A district or an area.
class Region {
  const Region({required this.id, required this.name});

  final int id;
  final String name;

  /// Reads a server dropdown, leaving out its "Select ..." entry.
  static List<Region> fromOptions(Object? options) => [
    for (final option in options as List<dynamic>? ?? const [])
      if (option case {
        'Value': final String value,
        'Text': final String text,
      } when value != '0')
        Region(id: int.parse(value), name: text),
  ];
}
