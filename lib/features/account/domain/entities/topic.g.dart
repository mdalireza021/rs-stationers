// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Topic _$TopicFromJson(Map<String, dynamic> json) => _Topic(
  id: (json['Id'] as num).toInt(),
  title: json['Title'] as String,
  seName: json['SeName'] as String?,
  body: json['Body'] as String?,
);

Map<String, dynamic> _$TopicToJson(_Topic instance) => <String, dynamic>{
  'Id': instance.id,
  'Title': instance.title,
  'SeName': instance.seName,
  'Body': instance.body,
};
