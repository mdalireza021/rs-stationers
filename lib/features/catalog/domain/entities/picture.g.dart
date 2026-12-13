// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Picture _$PictureFromJson(Map<String, dynamic> json) => _Picture(
  id: _id(json['Id']),
  imageUrl: json['ImageUrl'] as String?,
  thumbImageUrl: json['ThumbImageUrl'] as String?,
  fullSizeImageUrl: json['FullSizeImageUrl'] as String?,
  title: json['Title'] as String?,
  alternateText: json['AlternateText'] as String?,
);

Map<String, dynamic> _$PictureToJson(_Picture instance) => <String, dynamic>{
  'Id': instance.id,
  'ImageUrl': instance.imageUrl,
  'ThumbImageUrl': instance.thumbImageUrl,
  'FullSizeImageUrl': instance.fullSizeImageUrl,
  'Title': instance.title,
  'AlternateText': instance.alternateText,
};
