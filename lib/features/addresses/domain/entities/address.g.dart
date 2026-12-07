// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  id: (json['Id'] as num?)?.toInt(),
  firstName: json['FirstName'] as String?,
  lastName: json['LastName'] as String?,
  email: json['Email'] as String?,
  phone: json['Phone'] as String?,
  districtId: (json['DistrictId'] as num?)?.toInt(),
  districtName: json['DistrictName'] as String?,
  cityId: (json['CityId'] as num?)?.toInt(),
  cityName: json['CityName'] as String?,
  area: json['Area'] as String?,
  streetAddress: json['StreetAddress'] as String?,
  zipPostalCode: json['ZipPostalCode'] as String?,
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'Id': instance.id,
  'FirstName': instance.firstName,
  'LastName': instance.lastName,
  'Email': instance.email,
  'Phone': instance.phone,
  'DistrictId': instance.districtId,
  'DistrictName': instance.districtName,
  'CityId': instance.cityId,
  'CityName': instance.cityName,
  'Area': instance.area,
  'StreetAddress': instance.streetAddress,
  'ZipPostalCode': instance.zipPostalCode,
};

_AddressBook _$AddressBookFromJson(Map<String, dynamic> json) => _AddressBook(
  addresses:
      (json['Addresses'] as List<dynamic>?)
          ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Address>[],
  maxAddresses: (json['MaxAddresses'] as num?)?.toInt() ?? 10,
);

Map<String, dynamic> _$AddressBookToJson(_AddressBook instance) =>
    <String, dynamic>{
      'Addresses': instance.addresses.map((e) => e.toJson()).toList(),
      'MaxAddresses': instance.maxAddresses,
    };

_Region _$RegionFromJson(Map<String, dynamic> json) =>
    _Region(id: (json['Id'] as num).toInt(), name: json['Name'] as String);

Map<String, dynamic> _$RegionToJson(_Region instance) => <String, dynamic>{
  'Id': instance.id,
  'Name': instance.name,
};
