import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/entities/cart.dart';
import '../../../product/domain/entities/attribute_selection.dart';

part 'wishlist.freezed.dart';
part 'wishlist.g.dart';

@freezed
abstract class Wishlist with _$Wishlist {
  const Wishlist._();

  const factory Wishlist({
    @Default(<LineItem>[]) List<LineItem> items,
    @Default(0) int totalWishlistProducts,
  }) = _Wishlist;

  factory Wishlist.fromJson(Map<String, dynamic> json) =>
      _$WishlistFromJson(json);

  /// The line holding this product with exactly these options, if any.
  LineItem? find(int productId, List<AttributeSelection> selection) {
    Set<String> key(List<AttributeSelection>? attributes) => {
      for (final a in attributes ?? const <AttributeSelection>[])
        for (final value in a.valueIds) '${a.attributeId}:$value',
    };
    final wanted = key(selection);
    for (final item in items) {
      final have = key(item.attributes);
      if (item.productId == productId &&
          have.length == wanted.length &&
          have.containsAll(wanted)) {
        return item;
      }
    }
    return null;
  }
}
