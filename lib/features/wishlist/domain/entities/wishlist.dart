import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/entities/cart.dart';

part 'wishlist.freezed.dart';
part 'wishlist.g.dart';

@freezed
abstract class Wishlist with _$Wishlist {
  const factory Wishlist({
    @Default(<LineItem>[]) List<LineItem> items,
    @Default(0) int totalWishlistProducts,
  }) = _Wishlist;

  factory Wishlist.fromJson(Map<String, dynamic> json) =>
      _$WishlistFromJson(json);
}
