// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Wishlist _$WishlistFromJson(Map<String, dynamic> json) => _Wishlist(
  items:
      (json['Items'] as List<dynamic>?)
          ?.map((e) => LineItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LineItem>[],
  totalWishlistProducts: (json['TotalWishlistProducts'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WishlistToJson(_Wishlist instance) => <String, dynamic>{
  'Items': instance.items.map((e) => e.toJson()).toList(),
  'TotalWishlistProducts': instance.totalWishlistProducts,
};
