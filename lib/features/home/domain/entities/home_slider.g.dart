// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_slider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeSlider _$HomeSliderFromJson(Map<String, dynamic> json) => _HomeSlider(
  isEnabled: json['IsEnabled'] as bool? ?? false,
  autoPlay: json['AutoPlay'] as bool? ?? false,
  autoPlayTimeout: (json['AutoPlayTimeout'] as num?)?.toInt() ?? 5,
  sliders:
      (json['Sliders'] as List<dynamic>?)
          ?.map((e) => Slide.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Slide>[],
);

Map<String, dynamic> _$HomeSliderToJson(_HomeSlider instance) =>
    <String, dynamic>{
      'IsEnabled': instance.isEnabled,
      'AutoPlay': instance.autoPlay,
      'AutoPlayTimeout': instance.autoPlayTimeout,
      'Sliders': instance.sliders.map((e) => e.toJson()).toList(),
    };

_Slide _$SlideFromJson(Map<String, dynamic> json) => _Slide(
  id: (json['Id'] as num).toInt(),
  pictureUrl: json['PictureUrl'] as String?,
  mobilePictureUrl: json['MobilePictureUrl'] as String?,
  title: json['Title'] as String?,
  linkType: json['LinkType'] as String?,
  entityId: (json['EntityId'] as num?)?.toInt(),
  seName: json['SeName'] as String?,
  url: json['Url'] as String?,
);

Map<String, dynamic> _$SlideToJson(_Slide instance) => <String, dynamic>{
  'Id': instance.id,
  'PictureUrl': instance.pictureUrl,
  'MobilePictureUrl': instance.mobilePictureUrl,
  'Title': instance.title,
  'LinkType': instance.linkType,
  'EntityId': instance.entityId,
  'SeName': instance.seName,
  'Url': instance.url,
};
