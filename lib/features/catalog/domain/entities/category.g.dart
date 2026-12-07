// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: (json['Id'] as num).toInt(),
  name: json['Name'] as String,
  seName: json['SeName'] as String?,
  pictureUrl: json['PictureUrl'] as String?,
  showOnHomepage: json['ShowOnHomepage'] as bool? ?? false,
  subCategories:
      (json['SubCategories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Category>[],
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'Id': instance.id,
  'Name': instance.name,
  'SeName': instance.seName,
  'PictureUrl': instance.pictureUrl,
  'ShowOnHomepage': instance.showOnHomepage,
  'SubCategories': instance.subCategories.map((e) => e.toJson()).toList(),
};
