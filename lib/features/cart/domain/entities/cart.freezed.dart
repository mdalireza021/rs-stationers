// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Cart {

 List<LineItem> get items; String? get formattedSubTotal; num? get subTotalDiscount; String? get formattedSubTotalDiscount; num? get totalBeforeShipping; String? get formattedTotalBeforeShipping; num? get amountToOrderMinimum; String? get formattedAmountToOrderMinimum; num? get freeShippingOverAmount; num? get amountToFreeShipping; String? get formattedAmountToFreeShipping; bool get isFreeShipping; List<AppliedCoupon> get appliedCoupons; int get totalShoppingCartProducts; List<String> get warnings; bool get isCheckoutAllowed;
/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartCopyWith<Cart> get copyWith => _$CartCopyWithImpl<Cart>(this as Cart, _$identity);

  /// Serializes this Cart to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Cart;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cart&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal)&&(identical(other.subTotalDiscount, _this.subTotalDiscount) || other.subTotalDiscount == _this.subTotalDiscount)&&(identical(other.formattedSubTotalDiscount, _this.formattedSubTotalDiscount) || other.formattedSubTotalDiscount == _this.formattedSubTotalDiscount)&&(identical(other.totalBeforeShipping, _this.totalBeforeShipping) || other.totalBeforeShipping == _this.totalBeforeShipping)&&(identical(other.formattedTotalBeforeShipping, _this.formattedTotalBeforeShipping) || other.formattedTotalBeforeShipping == _this.formattedTotalBeforeShipping)&&(identical(other.amountToOrderMinimum, _this.amountToOrderMinimum) || other.amountToOrderMinimum == _this.amountToOrderMinimum)&&(identical(other.formattedAmountToOrderMinimum, _this.formattedAmountToOrderMinimum) || other.formattedAmountToOrderMinimum == _this.formattedAmountToOrderMinimum)&&(identical(other.freeShippingOverAmount, _this.freeShippingOverAmount) || other.freeShippingOverAmount == _this.freeShippingOverAmount)&&(identical(other.amountToFreeShipping, _this.amountToFreeShipping) || other.amountToFreeShipping == _this.amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, _this.formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == _this.formattedAmountToFreeShipping)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&const DeepCollectionEquality().equals(other.appliedCoupons, _this.appliedCoupons)&&(identical(other.totalShoppingCartProducts, _this.totalShoppingCartProducts) || other.totalShoppingCartProducts == _this.totalShoppingCartProducts)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.isCheckoutAllowed, _this.isCheckoutAllowed) || other.isCheckoutAllowed == _this.isCheckoutAllowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Cart;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.formattedSubTotal,_this.subTotalDiscount,_this.formattedSubTotalDiscount,_this.totalBeforeShipping,_this.formattedTotalBeforeShipping,_this.amountToOrderMinimum,_this.formattedAmountToOrderMinimum,_this.freeShippingOverAmount,_this.amountToFreeShipping,_this.formattedAmountToFreeShipping,_this.isFreeShipping,const DeepCollectionEquality().hash(_this.appliedCoupons),_this.totalShoppingCartProducts,const DeepCollectionEquality().hash(_this.warnings),_this.isCheckoutAllowed);
}

@override
String toString() {
  final _this = this as Cart;
  return 'Cart(items: ${_this.items}, formattedSubTotal: ${_this.formattedSubTotal}, subTotalDiscount: ${_this.subTotalDiscount}, formattedSubTotalDiscount: ${_this.formattedSubTotalDiscount}, totalBeforeShipping: ${_this.totalBeforeShipping}, formattedTotalBeforeShipping: ${_this.formattedTotalBeforeShipping}, amountToOrderMinimum: ${_this.amountToOrderMinimum}, formattedAmountToOrderMinimum: ${_this.formattedAmountToOrderMinimum}, freeShippingOverAmount: ${_this.freeShippingOverAmount}, amountToFreeShipping: ${_this.amountToFreeShipping}, formattedAmountToFreeShipping: ${_this.formattedAmountToFreeShipping}, isFreeShipping: ${_this.isFreeShipping}, appliedCoupons: ${_this.appliedCoupons}, totalShoppingCartProducts: ${_this.totalShoppingCartProducts}, warnings: ${_this.warnings}, isCheckoutAllowed: ${_this.isCheckoutAllowed})';
}


}

/// @nodoc
abstract mixin class $CartCopyWith<$Res>  {
  factory $CartCopyWith(Cart value, $Res Function(Cart) _then) = _$CartCopyWithImpl;
@useResult
$Res call({
 List<LineItem> items, String? formattedSubTotal, num? subTotalDiscount, String? formattedSubTotalDiscount, num? totalBeforeShipping, String? formattedTotalBeforeShipping, num? amountToOrderMinimum, String? formattedAmountToOrderMinimum, num? freeShippingOverAmount, num? amountToFreeShipping, String? formattedAmountToFreeShipping, bool isFreeShipping, List<AppliedCoupon> appliedCoupons, int totalShoppingCartProducts, List<String> warnings, bool isCheckoutAllowed
});




}
/// @nodoc
class _$CartCopyWithImpl<$Res>
    implements $CartCopyWith<$Res> {
  _$CartCopyWithImpl(this._self, this._then);

  final Cart _self;
  final $Res Function(Cart) _then;

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? formattedSubTotal = freezed,Object? subTotalDiscount = freezed,Object? formattedSubTotalDiscount = freezed,Object? totalBeforeShipping = freezed,Object? formattedTotalBeforeShipping = freezed,Object? amountToOrderMinimum = freezed,Object? formattedAmountToOrderMinimum = freezed,Object? freeShippingOverAmount = freezed,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? isFreeShipping = null,Object? appliedCoupons = null,Object? totalShoppingCartProducts = null,Object? warnings = null,Object? isCheckoutAllowed = null,}) {
  return _then(Cart(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,subTotalDiscount: freezed == subTotalDiscount ? _self.subTotalDiscount : subTotalDiscount // ignore: cast_nullable_to_non_nullable
as num?,formattedSubTotalDiscount: freezed == formattedSubTotalDiscount ? _self.formattedSubTotalDiscount : formattedSubTotalDiscount // ignore: cast_nullable_to_non_nullable
as String?,totalBeforeShipping: freezed == totalBeforeShipping ? _self.totalBeforeShipping : totalBeforeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedTotalBeforeShipping: freezed == formattedTotalBeforeShipping ? _self.formattedTotalBeforeShipping : formattedTotalBeforeShipping // ignore: cast_nullable_to_non_nullable
as String?,amountToOrderMinimum: freezed == amountToOrderMinimum ? _self.amountToOrderMinimum : amountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToOrderMinimum: freezed == formattedAmountToOrderMinimum ? _self.formattedAmountToOrderMinimum : formattedAmountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as String?,freeShippingOverAmount: freezed == freeShippingOverAmount ? _self.freeShippingOverAmount : freeShippingOverAmount // ignore: cast_nullable_to_non_nullable
as num?,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,appliedCoupons: null == appliedCoupons ? _self.appliedCoupons : appliedCoupons // ignore: cast_nullable_to_non_nullable
as List<AppliedCoupon>,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,isCheckoutAllowed: null == isCheckoutAllowed ? _self.isCheckoutAllowed : isCheckoutAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Cart].
extension CartPatterns on Cart {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cart value)  $default,){
final _that = this;
switch (_that) {
case _Cart():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cart value)?  $default,){
final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LineItem> items,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  List<AppliedCoupon> appliedCoupons,  int totalShoppingCartProducts,  List<String> warnings,  bool isCheckoutAllowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that.items,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.appliedCoupons,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LineItem> items,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  List<AppliedCoupon> appliedCoupons,  int totalShoppingCartProducts,  List<String> warnings,  bool isCheckoutAllowed)  $default,) {final _that = this;
switch (_that) {
case _Cart():
return $default(_that.items,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.appliedCoupons,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LineItem> items,  String? formattedSubTotal,  num? subTotalDiscount,  String? formattedSubTotalDiscount,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  List<AppliedCoupon> appliedCoupons,  int totalShoppingCartProducts,  List<String> warnings,  bool isCheckoutAllowed)?  $default,) {final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that.items,_that.formattedSubTotal,_that.subTotalDiscount,_that.formattedSubTotalDiscount,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.appliedCoupons,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cart extends Cart {
  const _Cart({ List<LineItem> items = const <LineItem>[], this.formattedSubTotal, this.subTotalDiscount, this.formattedSubTotalDiscount, this.totalBeforeShipping, this.formattedTotalBeforeShipping, this.amountToOrderMinimum, this.formattedAmountToOrderMinimum, this.freeShippingOverAmount, this.amountToFreeShipping, this.formattedAmountToFreeShipping, this.isFreeShipping = false,  List<AppliedCoupon> appliedCoupons = const <AppliedCoupon>[], this.totalShoppingCartProducts = 0,  List<String> warnings = const <String>[], this.isCheckoutAllowed = false}): _items = items,_appliedCoupons = appliedCoupons,_warnings = warnings,super._();
  factory _Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);

 final  List<LineItem> _items;
@override@JsonKey() List<LineItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? formattedSubTotal;
@override final  num? subTotalDiscount;
@override final  String? formattedSubTotalDiscount;
@override final  num? totalBeforeShipping;
@override final  String? formattedTotalBeforeShipping;
@override final  num? amountToOrderMinimum;
@override final  String? formattedAmountToOrderMinimum;
@override final  num? freeShippingOverAmount;
@override final  num? amountToFreeShipping;
@override final  String? formattedAmountToFreeShipping;
@override@JsonKey() final  bool isFreeShipping;
 final  List<AppliedCoupon> _appliedCoupons;
@override@JsonKey() List<AppliedCoupon> get appliedCoupons {
  if (_appliedCoupons is EqualUnmodifiableListView) return _appliedCoupons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appliedCoupons);
}

@override@JsonKey() final  int totalShoppingCartProducts;
 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

@override@JsonKey() final  bool isCheckoutAllowed;

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartCopyWith<_Cart> get copyWith => __$CartCopyWithImpl<_Cart>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cart&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal)&&(identical(other.subTotalDiscount, subTotalDiscount) || other.subTotalDiscount == subTotalDiscount)&&(identical(other.formattedSubTotalDiscount, formattedSubTotalDiscount) || other.formattedSubTotalDiscount == formattedSubTotalDiscount)&&(identical(other.totalBeforeShipping, totalBeforeShipping) || other.totalBeforeShipping == totalBeforeShipping)&&(identical(other.formattedTotalBeforeShipping, formattedTotalBeforeShipping) || other.formattedTotalBeforeShipping == formattedTotalBeforeShipping)&&(identical(other.amountToOrderMinimum, amountToOrderMinimum) || other.amountToOrderMinimum == amountToOrderMinimum)&&(identical(other.formattedAmountToOrderMinimum, formattedAmountToOrderMinimum) || other.formattedAmountToOrderMinimum == formattedAmountToOrderMinimum)&&(identical(other.freeShippingOverAmount, freeShippingOverAmount) || other.freeShippingOverAmount == freeShippingOverAmount)&&(identical(other.amountToFreeShipping, amountToFreeShipping) || other.amountToFreeShipping == amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == formattedAmountToFreeShipping)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&const DeepCollectionEquality().equals(other.appliedCoupons, _appliedCoupons)&&(identical(other.totalShoppingCartProducts, totalShoppingCartProducts) || other.totalShoppingCartProducts == totalShoppingCartProducts)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&(identical(other.isCheckoutAllowed, isCheckoutAllowed) || other.isCheckoutAllowed == isCheckoutAllowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),formattedSubTotal,subTotalDiscount,formattedSubTotalDiscount,totalBeforeShipping,formattedTotalBeforeShipping,amountToOrderMinimum,formattedAmountToOrderMinimum,freeShippingOverAmount,amountToFreeShipping,formattedAmountToFreeShipping,isFreeShipping,const DeepCollectionEquality().hash(_appliedCoupons),totalShoppingCartProducts,const DeepCollectionEquality().hash(_warnings),isCheckoutAllowed);
}

@override
String toString() {
    return 'Cart(items: $items, formattedSubTotal: $formattedSubTotal, subTotalDiscount: $subTotalDiscount, formattedSubTotalDiscount: $formattedSubTotalDiscount, totalBeforeShipping: $totalBeforeShipping, formattedTotalBeforeShipping: $formattedTotalBeforeShipping, amountToOrderMinimum: $amountToOrderMinimum, formattedAmountToOrderMinimum: $formattedAmountToOrderMinimum, freeShippingOverAmount: $freeShippingOverAmount, amountToFreeShipping: $amountToFreeShipping, formattedAmountToFreeShipping: $formattedAmountToFreeShipping, isFreeShipping: $isFreeShipping, appliedCoupons: $appliedCoupons, totalShoppingCartProducts: $totalShoppingCartProducts, warnings: $warnings, isCheckoutAllowed: $isCheckoutAllowed)';
}


}

/// @nodoc
abstract mixin class _$CartCopyWith<$Res> implements $CartCopyWith<$Res> {
  factory _$CartCopyWith(_Cart value, $Res Function(_Cart) _then) = __$CartCopyWithImpl;
@override @useResult
$Res call({
 List<LineItem> items, String? formattedSubTotal, num? subTotalDiscount, String? formattedSubTotalDiscount, num? totalBeforeShipping, String? formattedTotalBeforeShipping, num? amountToOrderMinimum, String? formattedAmountToOrderMinimum, num? freeShippingOverAmount, num? amountToFreeShipping, String? formattedAmountToFreeShipping, bool isFreeShipping, List<AppliedCoupon> appliedCoupons, int totalShoppingCartProducts, List<String> warnings, bool isCheckoutAllowed
});




}
/// @nodoc
class __$CartCopyWithImpl<$Res>
    implements _$CartCopyWith<$Res> {
  __$CartCopyWithImpl(this._self, this._then);

  final _Cart _self;
  final $Res Function(_Cart) _then;

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? formattedSubTotal = freezed,Object? subTotalDiscount = freezed,Object? formattedSubTotalDiscount = freezed,Object? totalBeforeShipping = freezed,Object? formattedTotalBeforeShipping = freezed,Object? amountToOrderMinimum = freezed,Object? formattedAmountToOrderMinimum = freezed,Object? freeShippingOverAmount = freezed,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? isFreeShipping = null,Object? appliedCoupons = null,Object? totalShoppingCartProducts = null,Object? warnings = null,Object? isCheckoutAllowed = null,}) {
  return _then(_Cart(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,subTotalDiscount: freezed == subTotalDiscount ? _self.subTotalDiscount : subTotalDiscount // ignore: cast_nullable_to_non_nullable
as num?,formattedSubTotalDiscount: freezed == formattedSubTotalDiscount ? _self.formattedSubTotalDiscount : formattedSubTotalDiscount // ignore: cast_nullable_to_non_nullable
as String?,totalBeforeShipping: freezed == totalBeforeShipping ? _self.totalBeforeShipping : totalBeforeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedTotalBeforeShipping: freezed == formattedTotalBeforeShipping ? _self.formattedTotalBeforeShipping : formattedTotalBeforeShipping // ignore: cast_nullable_to_non_nullable
as String?,amountToOrderMinimum: freezed == amountToOrderMinimum ? _self.amountToOrderMinimum : amountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToOrderMinimum: freezed == formattedAmountToOrderMinimum ? _self.formattedAmountToOrderMinimum : formattedAmountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as String?,freeShippingOverAmount: freezed == freeShippingOverAmount ? _self.freeShippingOverAmount : freeShippingOverAmount // ignore: cast_nullable_to_non_nullable
as num?,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,appliedCoupons: null == appliedCoupons ? _self._appliedCoupons : appliedCoupons // ignore: cast_nullable_to_non_nullable
as List<AppliedCoupon>,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,isCheckoutAllowed: null == isCheckoutAllowed ? _self.isCheckoutAllowed : isCheckoutAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LineItem {

 String get id; int get productId;/// Set on the line of a variant, whose [productId] is 0.
 int? get variantId; int? get catalogProductId; String? get productSeName; String get productName; Picture? get picture; String? get attributeInfo; List<AttributeSelection>? get attributes; String? get formattedUnitPrice; String? get formattedSubTotal; num? get discount; String? get formattedDiscount; int get quantity; int get orderMinimumQuantity; int? get orderMaximumQuantity; List<String> get warnings; bool get inStock;
/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineItemCopyWith<LineItem> get copyWith => _$LineItemCopyWithImpl<LineItem>(this as LineItem, _$identity);

  /// Serializes this LineItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LineItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.catalogProductId, _this.catalogProductId) || other.catalogProductId == _this.catalogProductId)&&(identical(other.productSeName, _this.productSeName) || other.productSeName == _this.productSeName)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.picture, _this.picture) || other.picture == _this.picture)&&(identical(other.attributeInfo, _this.attributeInfo) || other.attributeInfo == _this.attributeInfo)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes)&&(identical(other.formattedUnitPrice, _this.formattedUnitPrice) || other.formattedUnitPrice == _this.formattedUnitPrice)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.formattedDiscount, _this.formattedDiscount) || other.formattedDiscount == _this.formattedDiscount)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.orderMinimumQuantity, _this.orderMinimumQuantity) || other.orderMinimumQuantity == _this.orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, _this.orderMaximumQuantity) || other.orderMaximumQuantity == _this.orderMaximumQuantity)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LineItem;
  return Object.hash(runtimeType,_this.id,_this.productId,_this.variantId,_this.catalogProductId,_this.productSeName,_this.productName,_this.picture,_this.attributeInfo,const DeepCollectionEquality().hash(_this.attributes),_this.formattedUnitPrice,_this.formattedSubTotal,_this.discount,_this.formattedDiscount,_this.quantity,_this.orderMinimumQuantity,_this.orderMaximumQuantity,const DeepCollectionEquality().hash(_this.warnings),_this.inStock);
}

@override
String toString() {
  final _this = this as LineItem;
  return 'LineItem(id: ${_this.id}, productId: ${_this.productId}, variantId: ${_this.variantId}, catalogProductId: ${_this.catalogProductId}, productSeName: ${_this.productSeName}, productName: ${_this.productName}, picture: ${_this.picture}, attributeInfo: ${_this.attributeInfo}, attributes: ${_this.attributes}, formattedUnitPrice: ${_this.formattedUnitPrice}, formattedSubTotal: ${_this.formattedSubTotal}, discount: ${_this.discount}, formattedDiscount: ${_this.formattedDiscount}, quantity: ${_this.quantity}, orderMinimumQuantity: ${_this.orderMinimumQuantity}, orderMaximumQuantity: ${_this.orderMaximumQuantity}, warnings: ${_this.warnings}, inStock: ${_this.inStock})';
}


}

/// @nodoc
abstract mixin class $LineItemCopyWith<$Res>  {
  factory $LineItemCopyWith(LineItem value, $Res Function(LineItem) _then) = _$LineItemCopyWithImpl;
@useResult
$Res call({
 String id, int productId, int? variantId, int? catalogProductId, String? productSeName, String productName, Picture? picture, String? attributeInfo, List<AttributeSelection>? attributes, String? formattedUnitPrice, String? formattedSubTotal, num? discount, String? formattedDiscount, int quantity, int orderMinimumQuantity, int? orderMaximumQuantity, List<String> warnings, bool inStock
});


$PictureCopyWith<$Res>? get picture;

}
/// @nodoc
class _$LineItemCopyWithImpl<$Res>
    implements $LineItemCopyWith<$Res> {
  _$LineItemCopyWithImpl(this._self, this._then);

  final LineItem _self;
  final $Res Function(LineItem) _then;

/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? variantId = freezed,Object? catalogProductId = freezed,Object? productSeName = freezed,Object? productName = null,Object? picture = freezed,Object? attributeInfo = freezed,Object? attributes = freezed,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,Object? discount = freezed,Object? formattedDiscount = freezed,Object? quantity = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? warnings = null,Object? inStock = null,}) {
  return _then(LineItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,picture: freezed == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as Picture?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,attributes: freezed == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<AttributeSelection>?,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscount: freezed == formattedDiscount ? _self.formattedDiscount : formattedDiscount // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PictureCopyWith<$Res>? get picture {
    if (_self.picture == null) {
    return null;
  }

  return $PictureCopyWith<$Res>(_self.picture!, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// Adds pattern-matching-related methods to [LineItem].
extension LineItemPatterns on LineItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LineItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LineItem value)  $default,){
final _that = this;
switch (_that) {
case _LineItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LineItem value)?  $default,){
final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int productId,  int? variantId,  int? catalogProductId,  String? productSeName,  String productName,  Picture? picture,  String? attributeInfo,  List<AttributeSelection>? attributes,  String? formattedUnitPrice,  String? formattedSubTotal,  num? discount,  String? formattedDiscount,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity,  List<String> warnings,  bool inStock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that.id,_that.productId,_that.variantId,_that.catalogProductId,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.attributes,_that.formattedUnitPrice,_that.formattedSubTotal,_that.discount,_that.formattedDiscount,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int productId,  int? variantId,  int? catalogProductId,  String? productSeName,  String productName,  Picture? picture,  String? attributeInfo,  List<AttributeSelection>? attributes,  String? formattedUnitPrice,  String? formattedSubTotal,  num? discount,  String? formattedDiscount,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity,  List<String> warnings,  bool inStock)  $default,) {final _that = this;
switch (_that) {
case _LineItem():
return $default(_that.id,_that.productId,_that.variantId,_that.catalogProductId,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.attributes,_that.formattedUnitPrice,_that.formattedSubTotal,_that.discount,_that.formattedDiscount,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int productId,  int? variantId,  int? catalogProductId,  String? productSeName,  String productName,  Picture? picture,  String? attributeInfo,  List<AttributeSelection>? attributes,  String? formattedUnitPrice,  String? formattedSubTotal,  num? discount,  String? formattedDiscount,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity,  List<String> warnings,  bool inStock)?  $default,) {final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that.id,_that.productId,_that.variantId,_that.catalogProductId,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.attributes,_that.formattedUnitPrice,_that.formattedSubTotal,_that.discount,_that.formattedDiscount,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LineItem implements LineItem {
  const _LineItem({required this.id, required this.productId, this.variantId, this.catalogProductId, this.productSeName, required this.productName, this.picture, this.attributeInfo,  List<AttributeSelection>? attributes, this.formattedUnitPrice, this.formattedSubTotal, this.discount, this.formattedDiscount, this.quantity = 1, this.orderMinimumQuantity = 1, this.orderMaximumQuantity,  List<String> warnings = const <String>[], this.inStock = true}): _attributes = attributes,_warnings = warnings;
  factory _LineItem.fromJson(Map<String, dynamic> json) => _$LineItemFromJson(json);

@override final  String id;
@override final  int productId;
/// Set on the line of a variant, whose [productId] is 0.
@override final  int? variantId;
@override final  int? catalogProductId;
@override final  String? productSeName;
@override final  String productName;
@override final  Picture? picture;
@override final  String? attributeInfo;
 final  List<AttributeSelection>? _attributes;
@override List<AttributeSelection>? get attributes {
  final value = _attributes;
  if (value == null) return null;
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? formattedUnitPrice;
@override final  String? formattedSubTotal;
@override final  num? discount;
@override final  String? formattedDiscount;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  int orderMinimumQuantity;
@override final  int? orderMaximumQuantity;
 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

@override@JsonKey() final  bool inStock;

/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineItemCopyWith<_LineItem> get copyWith => __$LineItemCopyWithImpl<_LineItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LineItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineItem&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.catalogProductId, catalogProductId) || other.catalogProductId == catalogProductId)&&(identical(other.productSeName, productSeName) || other.productSeName == productSeName)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.picture, picture) || other.picture == picture)&&(identical(other.attributeInfo, attributeInfo) || other.attributeInfo == attributeInfo)&&const DeepCollectionEquality().equals(other.attributes, _attributes)&&(identical(other.formattedUnitPrice, formattedUnitPrice) || other.formattedUnitPrice == formattedUnitPrice)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.formattedDiscount, formattedDiscount) || other.formattedDiscount == formattedDiscount)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.orderMinimumQuantity, orderMinimumQuantity) || other.orderMinimumQuantity == orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, orderMaximumQuantity) || other.orderMaximumQuantity == orderMaximumQuantity)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&(identical(other.inStock, inStock) || other.inStock == inStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,productId,variantId,catalogProductId,productSeName,productName,picture,attributeInfo,const DeepCollectionEquality().hash(_attributes),formattedUnitPrice,formattedSubTotal,discount,formattedDiscount,quantity,orderMinimumQuantity,orderMaximumQuantity,const DeepCollectionEquality().hash(_warnings),inStock);
}

@override
String toString() {
    return 'LineItem(id: $id, productId: $productId, variantId: $variantId, catalogProductId: $catalogProductId, productSeName: $productSeName, productName: $productName, picture: $picture, attributeInfo: $attributeInfo, attributes: $attributes, formattedUnitPrice: $formattedUnitPrice, formattedSubTotal: $formattedSubTotal, discount: $discount, formattedDiscount: $formattedDiscount, quantity: $quantity, orderMinimumQuantity: $orderMinimumQuantity, orderMaximumQuantity: $orderMaximumQuantity, warnings: $warnings, inStock: $inStock)';
}


}

/// @nodoc
abstract mixin class _$LineItemCopyWith<$Res> implements $LineItemCopyWith<$Res> {
  factory _$LineItemCopyWith(_LineItem value, $Res Function(_LineItem) _then) = __$LineItemCopyWithImpl;
@override @useResult
$Res call({
 String id, int productId, int? variantId, int? catalogProductId, String? productSeName, String productName, Picture? picture, String? attributeInfo, List<AttributeSelection>? attributes, String? formattedUnitPrice, String? formattedSubTotal, num? discount, String? formattedDiscount, int quantity, int orderMinimumQuantity, int? orderMaximumQuantity, List<String> warnings, bool inStock
});


@override $PictureCopyWith<$Res>? get picture;

}
/// @nodoc
class __$LineItemCopyWithImpl<$Res>
    implements _$LineItemCopyWith<$Res> {
  __$LineItemCopyWithImpl(this._self, this._then);

  final _LineItem _self;
  final $Res Function(_LineItem) _then;

/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? variantId = freezed,Object? catalogProductId = freezed,Object? productSeName = freezed,Object? productName = null,Object? picture = freezed,Object? attributeInfo = freezed,Object? attributes = freezed,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,Object? discount = freezed,Object? formattedDiscount = freezed,Object? quantity = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? warnings = null,Object? inStock = null,}) {
  return _then(_LineItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,picture: freezed == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as Picture?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,attributes: freezed == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<AttributeSelection>?,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscount: freezed == formattedDiscount ? _self.formattedDiscount : formattedDiscount // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PictureCopyWith<$Res>? get picture {
    if (_self.picture == null) {
    return null;
  }

  return $PictureCopyWith<$Res>(_self.picture!, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// @nodoc
mixin _$AppliedCoupon {

 String get couponCode; String? get discountName; bool get isValid; String? get message;
/// Create a copy of AppliedCoupon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppliedCouponCopyWith<AppliedCoupon> get copyWith => _$AppliedCouponCopyWithImpl<AppliedCoupon>(this as AppliedCoupon, _$identity);

  /// Serializes this AppliedCoupon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppliedCoupon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppliedCoupon&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.discountName, _this.discountName) || other.discountName == _this.discountName)&&(identical(other.isValid, _this.isValid) || other.isValid == _this.isValid)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppliedCoupon;
  return Object.hash(runtimeType,_this.couponCode,_this.discountName,_this.isValid,_this.message);
}

@override
String toString() {
  final _this = this as AppliedCoupon;
  return 'AppliedCoupon(couponCode: ${_this.couponCode}, discountName: ${_this.discountName}, isValid: ${_this.isValid}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $AppliedCouponCopyWith<$Res>  {
  factory $AppliedCouponCopyWith(AppliedCoupon value, $Res Function(AppliedCoupon) _then) = _$AppliedCouponCopyWithImpl;
@useResult
$Res call({
 String couponCode, String? discountName, bool isValid, String? message
});




}
/// @nodoc
class _$AppliedCouponCopyWithImpl<$Res>
    implements $AppliedCouponCopyWith<$Res> {
  _$AppliedCouponCopyWithImpl(this._self, this._then);

  final AppliedCoupon _self;
  final $Res Function(AppliedCoupon) _then;

/// Create a copy of AppliedCoupon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? couponCode = null,Object? discountName = freezed,Object? isValid = null,Object? message = freezed,}) {
  return _then(AppliedCoupon(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,discountName: freezed == discountName ? _self.discountName : discountName // ignore: cast_nullable_to_non_nullable
as String?,isValid: null == isValid ? _self.isValid : isValid // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppliedCoupon].
extension AppliedCouponPatterns on AppliedCoupon {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppliedCoupon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppliedCoupon() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppliedCoupon value)  $default,){
final _that = this;
switch (_that) {
case _AppliedCoupon():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppliedCoupon value)?  $default,){
final _that = this;
switch (_that) {
case _AppliedCoupon() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String couponCode,  String? discountName,  bool isValid,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppliedCoupon() when $default != null:
return $default(_that.couponCode,_that.discountName,_that.isValid,_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String couponCode,  String? discountName,  bool isValid,  String? message)  $default,) {final _that = this;
switch (_that) {
case _AppliedCoupon():
return $default(_that.couponCode,_that.discountName,_that.isValid,_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String couponCode,  String? discountName,  bool isValid,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _AppliedCoupon() when $default != null:
return $default(_that.couponCode,_that.discountName,_that.isValid,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppliedCoupon implements AppliedCoupon {
  const _AppliedCoupon({required this.couponCode, this.discountName, this.isValid = true, this.message});
  factory _AppliedCoupon.fromJson(Map<String, dynamic> json) => _$AppliedCouponFromJson(json);

@override final  String couponCode;
@override final  String? discountName;
@override@JsonKey() final  bool isValid;
@override final  String? message;

/// Create a copy of AppliedCoupon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppliedCouponCopyWith<_AppliedCoupon> get copyWith => __$AppliedCouponCopyWithImpl<_AppliedCoupon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppliedCouponToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppliedCoupon&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.discountName, discountName) || other.discountName == discountName)&&(identical(other.isValid, isValid) || other.isValid == isValid)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,couponCode,discountName,isValid,message);
}

@override
String toString() {
    return 'AppliedCoupon(couponCode: $couponCode, discountName: $discountName, isValid: $isValid, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AppliedCouponCopyWith<$Res> implements $AppliedCouponCopyWith<$Res> {
  factory _$AppliedCouponCopyWith(_AppliedCoupon value, $Res Function(_AppliedCoupon) _then) = __$AppliedCouponCopyWithImpl;
@override @useResult
$Res call({
 String couponCode, String? discountName, bool isValid, String? message
});




}
/// @nodoc
class __$AppliedCouponCopyWithImpl<$Res>
    implements _$AppliedCouponCopyWith<$Res> {
  __$AppliedCouponCopyWithImpl(this._self, this._then);

  final _AppliedCoupon _self;
  final $Res Function(_AppliedCoupon) _then;

/// Create a copy of AppliedCoupon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? couponCode = null,Object? discountName = freezed,Object? isValid = null,Object? message = freezed,}) {
  return _then(_AppliedCoupon(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,discountName: freezed == discountName ? _self.discountName : discountName // ignore: cast_nullable_to_non_nullable
as String?,isValid: null == isValid ? _self.isValid : isValid // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
