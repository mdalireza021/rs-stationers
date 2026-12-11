import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../catalog/domain/entities/picture.dart';
import '../../../product/domain/entities/attribute_selection.dart';

part 'cart.freezed.dart';
part 'cart.g.dart';

/// The cart as the server priced it. Totals are never computed on the device.
@freezed
abstract class Cart with _$Cart {
  const Cart._();

  const factory Cart({
    @Default(<LineItem>[]) List<LineItem> items,
    String? formattedSubTotal,
    num? subTotalDiscount,
    String? formattedSubTotalDiscount,
    // Null from a server that does not send these yet.
    num? totalBeforeShipping,
    String? formattedTotalBeforeShipping,
    num? amountToOrderMinimum,
    String? formattedAmountToOrderMinimum,
    num? freeShippingOverAmount,
    num? amountToFreeShipping,
    String? formattedAmountToFreeShipping,
    @Default(false) bool isFreeShipping,
    @Default(<AppliedCoupon>[]) List<AppliedCoupon> appliedCoupons,
    @Default(0) int totalShoppingCartProducts,
    @Default(<String>[]) List<String> warnings,
    @Default(false) bool isCheckoutAllowed,
  }) = _Cart;

  factory Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);

  LineItem? variantLine(int variantId) =>
      items.where((item) => item.variantId == variantId).firstOrNull;

  /// How many of a product the cart holds, over all its variants.
  int productQuantity(int productId) => items
      .where((item) => item.catalogProductId == productId)
      .fold(0, (sum, item) => sum + item.quantity);
}

/// A line of the cart or of the wishlist.
@freezed
abstract class LineItem with _$LineItem {
  const factory LineItem({
    required String id,
    required int productId,

    /// Set on the line of a variant, whose [productId] is 0.
    int? variantId,
    int? catalogProductId,
    String? productSeName,
    required String productName,
    Picture? picture,
    String? attributeInfo,
    List<AttributeSelection>? attributes,
    String? formattedUnitPrice,
    String? formattedSubTotal,
    num? discount,
    String? formattedDiscount,
    @Default(1) int quantity,
    @Default(1) int orderMinimumQuantity,
    int? orderMaximumQuantity,
    @Default(<String>[]) List<String> warnings,
    @Default(true) bool inStock,
  }) = _LineItem;

  factory LineItem.fromJson(Map<String, dynamic> json) =>
      _$LineItemFromJson(json);
}

@freezed
abstract class AppliedCoupon with _$AppliedCoupon {
  const factory AppliedCoupon({
    required String couponCode,
    String? discountName,
    @Default(true) bool isValid,
    String? message,
  }) = _AppliedCoupon;

  factory AppliedCoupon.fromJson(Map<String, dynamic> json) =>
      _$AppliedCouponFromJson(json);
}
