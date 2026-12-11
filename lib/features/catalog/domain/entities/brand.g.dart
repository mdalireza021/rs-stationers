// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Brand _$BrandFromJson(Map<String, dynamic> json) => _Brand(
  brandId: (json['BrandId'] as num).toInt(),
  name: json['Name'] as String,
  slug: json['Slug'] as String,
  imageUrl: json['ImageUrl'] as String?,
);

Map<String, dynamic> _$BrandToJson(_Brand instance) => <String, dynamic>{
  'BrandId': instance.brandId,
  'Name': instance.name,
  'Slug': instance.slug,
  'ImageUrl': instance.imageUrl,
};
