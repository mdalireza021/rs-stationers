import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';
part 'address.g.dart';

@freezed
abstract class Address with _$Address {
  const Address._();

  const factory Address({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    int? districtId,
    String? districtName,
    int? cityId,
    String? cityName,
    String? area,
    String? streetAddress,
    String? zipPostalCode,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  /// The request body: every writable property, nothing else.
  Map<String, dynamic> toBody() => {
    'FirstName': firstName,
    'LastName': lastName,
    'Email': email,
    'Phone': phone,
    'DistrictId': districtId,
    'CityId': cityId,
    'Area': area,
    'StreetAddress': streetAddress,
    'ZipPostalCode': zipPostalCode,
  };

  String get fullName => [firstName, lastName].nonNulls.join(' ');

  /// Street, area, city, district and postal code on two lines.
  String get lines => [
    [streetAddress, area].nonNulls.join(', '),
    [cityName, districtName, zipPostalCode].nonNulls.join(', '),
  ].where((line) => line.isNotEmpty).join('\n');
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

/// A district or a city.
@freezed
abstract class Region with _$Region {
  const factory Region({required int id, required String name}) = _Region;

  factory Region.fromJson(Map<String, dynamic> json) => _$RegionFromJson(json);
}
