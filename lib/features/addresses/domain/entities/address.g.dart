// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  id: (json['Id'] as num?)?.toInt(),
  isDefaultAddress: json['IsDefaultAddress'] as bool? ?? false,
  addressType: (json['AddressType'] as num?)?.toInt() ?? 1,
  fullName: json['FullName'] as String?,
  email: json['Email'] as String?,
  phone: json['Phone'] as String?,
  countryId: (json['CountryId'] as num?)?.toInt(),
  countryName: json['CountryName'] as String?,
  districtId: (json['DistrictId'] as num?)?.toInt(),
  districtName: json['DistrictName'] as String?,
  areaId: (json['AreaId'] as num?)?.toInt(),
  areaName: json['AreaName'] as String?,
  streetAddress: json['StreetAddress'] as String?,
  zipPostalCode: json['ZipPostalCode'] as String?,
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'Id': instance.id,
  'IsDefaultAddress': instance.isDefaultAddress,
  'AddressType': instance.addressType,
  'FullName': instance.fullName,
  'Email': instance.email,
  'Phone': instance.phone,
  'CountryId': instance.countryId,
  'CountryName': instance.countryName,
  'DistrictId': instance.districtId,
  'DistrictName': instance.districtName,
  'AreaId': instance.areaId,
  'AreaName': instance.areaName,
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
