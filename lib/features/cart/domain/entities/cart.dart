import 'package:flutter/foundation.dart';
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
    @JsonKey(fromJson: _lines) @Default(<LineItem>[]) List<LineItem> items,
    String? formattedSubTotal,
    // Null from a server that does not send these yet.
    num? totalBeforeShipping,
    String? formattedTotalBeforeShipping,
    num? amountToOrderMinimum,
    String? formattedAmountToOrderMinimum,
    num? freeShippingOverAmount,
    num? amountToFreeShipping,
    String? formattedAmountToFreeShipping,
    @Default(false) bool isFreeShipping,
    @Default(0) int totalShoppingCartProducts,
    @JsonKey(fromJson: _texts) @Default(<String>[]) List<String> warnings,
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
    @JsonKey(fromJson: _text) required String id,
    @JsonKey(fromJson: _number) @Default(0) int productId,

    /// Set on the line of a variant, whose [productId] is 0.
    int? variantId,
    int? catalogProductId,
    String? productSeName,
    @JsonKey(fromJson: _text) @Default('') String productName,
    Picture? picture,
    String? attributeInfo,
    List<AttributeSelection>? attributes,
    String? formattedUnitPrice,
    String? formattedSubTotal,
    @Default(1) int quantity,
    @Default(1) int orderMinimumQuantity,
    int? orderMaximumQuantity,
    @JsonKey(fromJson: _texts) @Default(<String>[]) List<String> warnings,
    @Default(true) bool inStock,
  }) = _LineItem;

  factory LineItem.fromJson(Map<String, dynamic> json) =>
      _$LineItemFromJson(json);
}

// The server's JSON is read leniently: one odd value must not hide the cart.

String _text(Object? value) => value?.toString() ?? '';

int _number(Object? value) =>
    value is num ? value.toInt() : int.tryParse('$value') ?? 0;

List<String> _texts(Object? value) => [
  if (value is List)
    for (final item in value)
      if (item?.toString() case final text? when text.trim().isNotEmpty) text,
];

/// A line that cannot be read is left out; the server still prices the cart.
List<LineItem> _lines(Object? value) => [
  if (value is List)
    for (final item in value)
      ?_line(item),
];

LineItem? _line(Object? json) {
  try {
    return LineItem.fromJson(json as Map<String, dynamic>);
  } catch (error) {
    debugPrint('Cart line skipped: $error');
    return null;
  }
}
