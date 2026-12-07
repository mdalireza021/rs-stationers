// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attribute_selection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttributeSelection _$AttributeSelectionFromJson(Map<String, dynamic> json) =>
    _AttributeSelection(
      attributeId: (json['AttributeId'] as num).toInt(),
      valueIds:
          (json['ValueIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
    );

Map<String, dynamic> _$AttributeSelectionToJson(_AttributeSelection instance) =>
    <String, dynamic>{
      'AttributeId': instance.attributeId,
      'ValueIds': instance.valueIds,
    };
