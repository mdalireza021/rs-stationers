// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manufacturer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Manufacturer _$ManufacturerFromJson(Map<String, dynamic> json) =>
    _Manufacturer(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      pictureUrl: json['PictureUrl'] as String?,
    );

Map<String, dynamic> _$ManufacturerToJson(_Manufacturer instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'PictureUrl': instance.pictureUrl,
    };
