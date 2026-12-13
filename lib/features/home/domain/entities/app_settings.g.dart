// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  showHomepageSlider: json['ShowHomepageSlider'] as bool?,
  showFeaturedProducts: json['ShowFeaturedProducts'] as bool?,
  androidVersion: json['AndroidVersion'] as String?,
  andriodForceUpdate: json['AndriodForceUpdate'] as bool?,
  playStoreUrl: json['PlayStoreUrl'] as String?,
  iosVersion: json['IOSVersion'] as String?,
  iosForceUpdate: json['IOSForceUpdate'] as bool?,
  appStoreUrl: json['AppStoreUrl'] as String?,
  logoUrl: json['LogoUrl'] as String?,
  storeClosed: json['StoreClosed'] as bool?,
  wishlistEnabled: json['WishlistEnabled'] as bool?,
  shoppingCartEnabled: json['ShoppingCartEnabled'] as bool?,
  allowCustomersToUploadAvatars: json['AllowCustomersToUploadAvatars'] as bool?,
  avatarMaximumSizeBytes: (json['AvatarMaximumSizeBytes'] as num?)?.toInt(),
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'ShowHomepageSlider': instance.showHomepageSlider,
      'ShowFeaturedProducts': instance.showFeaturedProducts,
      'AndroidVersion': instance.androidVersion,
      'AndriodForceUpdate': instance.andriodForceUpdate,
      'PlayStoreUrl': instance.playStoreUrl,
      'IOSVersion': instance.iosVersion,
      'IOSForceUpdate': instance.iosForceUpdate,
      'AppStoreUrl': instance.appStoreUrl,
      'LogoUrl': instance.logoUrl,
      'StoreClosed': instance.storeClosed,
      'WishlistEnabled': instance.wishlistEnabled,
      'ShoppingCartEnabled': instance.shoppingCartEnabled,
      'AllowCustomersToUploadAvatars': instance.allowCustomersToUploadAvatars,
      'AvatarMaximumSizeBytes': instance.avatarMaximumSizeBytes,
    };
