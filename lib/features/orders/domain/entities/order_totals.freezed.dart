// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_totals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderTotals {

 String get currency; String get itemsSubtotal; String get productDiscountTotal; String get couponDiscountTotal; String get itemsTotal;/// The delivery amounts are null while there is no address to price.
 String? get shippingSubtotal; String? get shippingDiscountTotal; String? get shippingTotal; String get feeTotal; String? get discountTotal; String? get grandTotal;/// False while delivery is unknown: the total is not final.
 bool get isFinal;
/// Create a copy of OrderTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTotalsCopyWith<OrderTotals> get copyWith => _$OrderTotalsCopyWithImpl<OrderTotals>(this as OrderTotals, _$identity);

  /// Serializes this OrderTotals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderTotals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTotals&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.itemsSubtotal, _this.itemsSubtotal) || other.itemsSubtotal == _this.itemsSubtotal)&&(identical(other.productDiscountTotal, _this.productDiscountTotal) || other.productDiscountTotal == _this.productDiscountTotal)&&(identical(other.couponDiscountTotal, _this.couponDiscountTotal) || other.couponDiscountTotal == _this.couponDiscountTotal)&&(identical(other.itemsTotal, _this.itemsTotal) || other.itemsTotal == _this.itemsTotal)&&(identical(other.shippingSubtotal, _this.shippingSubtotal) || other.shippingSubtotal == _this.shippingSubtotal)&&(identical(other.shippingDiscountTotal, _this.shippingDiscountTotal) || other.shippingDiscountTotal == _this.shippingDiscountTotal)&&(identical(other.shippingTotal, _this.shippingTotal) || other.shippingTotal == _this.shippingTotal)&&(identical(other.feeTotal, _this.feeTotal) || other.feeTotal == _this.feeTotal)&&(identical(other.discountTotal, _this.discountTotal) || other.discountTotal == _this.discountTotal)&&(identical(other.grandTotal, _this.grandTotal) || other.grandTotal == _this.grandTotal)&&(identical(other.isFinal, _this.isFinal) || other.isFinal == _this.isFinal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderTotals;
  return Object.hash(runtimeType,_this.currency,_this.itemsSubtotal,_this.productDiscountTotal,_this.couponDiscountTotal,_this.itemsTotal,_this.shippingSubtotal,_this.shippingDiscountTotal,_this.shippingTotal,_this.feeTotal,_this.discountTotal,_this.grandTotal,_this.isFinal);
}

@override
String toString() {
  final _this = this as OrderTotals;
  return 'OrderTotals(currency: ${_this.currency}, itemsSubtotal: ${_this.itemsSubtotal}, productDiscountTotal: ${_this.productDiscountTotal}, couponDiscountTotal: ${_this.couponDiscountTotal}, itemsTotal: ${_this.itemsTotal}, shippingSubtotal: ${_this.shippingSubtotal}, shippingDiscountTotal: ${_this.shippingDiscountTotal}, shippingTotal: ${_this.shippingTotal}, feeTotal: ${_this.feeTotal}, discountTotal: ${_this.discountTotal}, grandTotal: ${_this.grandTotal}, isFinal: ${_this.isFinal})';
}


}

/// @nodoc
abstract mixin class $OrderTotalsCopyWith<$Res>  {
  factory $OrderTotalsCopyWith(OrderTotals value, $Res Function(OrderTotals) _then) = _$OrderTotalsCopyWithImpl;
@useResult
$Res call({
 String currency, String itemsSubtotal, String productDiscountTotal, String couponDiscountTotal, String itemsTotal, String? shippingSubtotal, String? shippingDiscountTotal, String? shippingTotal, String feeTotal, String? discountTotal, String? grandTotal, bool isFinal
});




}
/// @nodoc
class _$OrderTotalsCopyWithImpl<$Res>
    implements $OrderTotalsCopyWith<$Res> {
  _$OrderTotalsCopyWithImpl(this._self, this._then);

  final OrderTotals _self;
  final $Res Function(OrderTotals) _then;

/// Create a copy of OrderTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? itemsSubtotal = null,Object? productDiscountTotal = null,Object? couponDiscountTotal = null,Object? itemsTotal = null,Object? shippingSubtotal = freezed,Object? shippingDiscountTotal = freezed,Object? shippingTotal = freezed,Object? feeTotal = null,Object? discountTotal = freezed,Object? grandTotal = freezed,Object? isFinal = null,}) {
  return _then(OrderTotals(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,itemsSubtotal: null == itemsSubtotal ? _self.itemsSubtotal : itemsSubtotal // ignore: cast_nullable_to_non_nullable
as String,productDiscountTotal: null == productDiscountTotal ? _self.productDiscountTotal : productDiscountTotal // ignore: cast_nullable_to_non_nullable
as String,couponDiscountTotal: null == couponDiscountTotal ? _self.couponDiscountTotal : couponDiscountTotal // ignore: cast_nullable_to_non_nullable
as String,itemsTotal: null == itemsTotal ? _self.itemsTotal : itemsTotal // ignore: cast_nullable_to_non_nullable
as String,shippingSubtotal: freezed == shippingSubtotal ? _self.shippingSubtotal : shippingSubtotal // ignore: cast_nullable_to_non_nullable
as String?,shippingDiscountTotal: freezed == shippingDiscountTotal ? _self.shippingDiscountTotal : shippingDiscountTotal // ignore: cast_nullable_to_non_nullable
as String?,shippingTotal: freezed == shippingTotal ? _self.shippingTotal : shippingTotal // ignore: cast_nullable_to_non_nullable
as String?,feeTotal: null == feeTotal ? _self.feeTotal : feeTotal // ignore: cast_nullable_to_non_nullable
as String,discountTotal: freezed == discountTotal ? _self.discountTotal : discountTotal // ignore: cast_nullable_to_non_nullable
as String?,grandTotal: freezed == grandTotal ? _self.grandTotal : grandTotal // ignore: cast_nullable_to_non_nullable
as String?,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderTotals].
extension OrderTotalsPatterns on OrderTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTotals value)  $default,){
final _that = this;
switch (_that) {
case _OrderTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTotals value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency,  String itemsSubtotal,  String productDiscountTotal,  String couponDiscountTotal,  String itemsTotal,  String? shippingSubtotal,  String? shippingDiscountTotal,  String? shippingTotal,  String feeTotal,  String? discountTotal,  String? grandTotal,  bool isFinal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderTotals() when $default != null:
return $default(_that.currency,_that.itemsSubtotal,_that.productDiscountTotal,_that.couponDiscountTotal,_that.itemsTotal,_that.shippingSubtotal,_that.shippingDiscountTotal,_that.shippingTotal,_that.feeTotal,_that.discountTotal,_that.grandTotal,_that.isFinal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency,  String itemsSubtotal,  String productDiscountTotal,  String couponDiscountTotal,  String itemsTotal,  String? shippingSubtotal,  String? shippingDiscountTotal,  String? shippingTotal,  String feeTotal,  String? discountTotal,  String? grandTotal,  bool isFinal)  $default,) {final _that = this;
switch (_that) {
case _OrderTotals():
return $default(_that.currency,_that.itemsSubtotal,_that.productDiscountTotal,_that.couponDiscountTotal,_that.itemsTotal,_that.shippingSubtotal,_that.shippingDiscountTotal,_that.shippingTotal,_that.feeTotal,_that.discountTotal,_that.grandTotal,_that.isFinal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency,  String itemsSubtotal,  String productDiscountTotal,  String couponDiscountTotal,  String itemsTotal,  String? shippingSubtotal,  String? shippingDiscountTotal,  String? shippingTotal,  String feeTotal,  String? discountTotal,  String? grandTotal,  bool isFinal)?  $default,) {final _that = this;
switch (_that) {
case _OrderTotals() when $default != null:
return $default(_that.currency,_that.itemsSubtotal,_that.productDiscountTotal,_that.couponDiscountTotal,_that.itemsTotal,_that.shippingSubtotal,_that.shippingDiscountTotal,_that.shippingTotal,_that.feeTotal,_that.discountTotal,_that.grandTotal,_that.isFinal);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.none)
class _OrderTotals implements OrderTotals {
  const _OrderTotals({this.currency = 'BDT', this.itemsSubtotal = '0.00', this.productDiscountTotal = '0.00', this.couponDiscountTotal = '0.00', this.itemsTotal = '0.00', this.shippingSubtotal, this.shippingDiscountTotal, this.shippingTotal, this.feeTotal = '0.00', this.discountTotal, this.grandTotal, this.isFinal = false});
  factory _OrderTotals.fromJson(Map<String, dynamic> json) => _$OrderTotalsFromJson(json);

@override@JsonKey() final  String currency;
@override@JsonKey() final  String itemsSubtotal;
@override@JsonKey() final  String productDiscountTotal;
@override@JsonKey() final  String couponDiscountTotal;
@override@JsonKey() final  String itemsTotal;
/// The delivery amounts are null while there is no address to price.
@override final  String? shippingSubtotal;
@override final  String? shippingDiscountTotal;
@override final  String? shippingTotal;
@override@JsonKey() final  String feeTotal;
@override final  String? discountTotal;
@override final  String? grandTotal;
/// False while delivery is unknown: the total is not final.
@override@JsonKey() final  bool isFinal;

/// Create a copy of OrderTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTotalsCopyWith<_OrderTotals> get copyWith => __$OrderTotalsCopyWithImpl<_OrderTotals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderTotalsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTotals&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.itemsSubtotal, itemsSubtotal) || other.itemsSubtotal == itemsSubtotal)&&(identical(other.productDiscountTotal, productDiscountTotal) || other.productDiscountTotal == productDiscountTotal)&&(identical(other.couponDiscountTotal, couponDiscountTotal) || other.couponDiscountTotal == couponDiscountTotal)&&(identical(other.itemsTotal, itemsTotal) || other.itemsTotal == itemsTotal)&&(identical(other.shippingSubtotal, shippingSubtotal) || other.shippingSubtotal == shippingSubtotal)&&(identical(other.shippingDiscountTotal, shippingDiscountTotal) || other.shippingDiscountTotal == shippingDiscountTotal)&&(identical(other.shippingTotal, shippingTotal) || other.shippingTotal == shippingTotal)&&(identical(other.feeTotal, feeTotal) || other.feeTotal == feeTotal)&&(identical(other.discountTotal, discountTotal) || other.discountTotal == discountTotal)&&(identical(other.grandTotal, grandTotal) || other.grandTotal == grandTotal)&&(identical(other.isFinal, isFinal) || other.isFinal == isFinal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,itemsSubtotal,productDiscountTotal,couponDiscountTotal,itemsTotal,shippingSubtotal,shippingDiscountTotal,shippingTotal,feeTotal,discountTotal,grandTotal,isFinal);
}

@override
String toString() {
    return 'OrderTotals(currency: $currency, itemsSubtotal: $itemsSubtotal, productDiscountTotal: $productDiscountTotal, couponDiscountTotal: $couponDiscountTotal, itemsTotal: $itemsTotal, shippingSubtotal: $shippingSubtotal, shippingDiscountTotal: $shippingDiscountTotal, shippingTotal: $shippingTotal, feeTotal: $feeTotal, discountTotal: $discountTotal, grandTotal: $grandTotal, isFinal: $isFinal)';
}


}

/// @nodoc
abstract mixin class _$OrderTotalsCopyWith<$Res> implements $OrderTotalsCopyWith<$Res> {
  factory _$OrderTotalsCopyWith(_OrderTotals value, $Res Function(_OrderTotals) _then) = __$OrderTotalsCopyWithImpl;
@override @useResult
$Res call({
 String currency, String itemsSubtotal, String productDiscountTotal, String couponDiscountTotal, String itemsTotal, String? shippingSubtotal, String? shippingDiscountTotal, String? shippingTotal, String feeTotal, String? discountTotal, String? grandTotal, bool isFinal
});




}
/// @nodoc
class __$OrderTotalsCopyWithImpl<$Res>
    implements _$OrderTotalsCopyWith<$Res> {
  __$OrderTotalsCopyWithImpl(this._self, this._then);

  final _OrderTotals _self;
  final $Res Function(_OrderTotals) _then;

/// Create a copy of OrderTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? itemsSubtotal = null,Object? productDiscountTotal = null,Object? couponDiscountTotal = null,Object? itemsTotal = null,Object? shippingSubtotal = freezed,Object? shippingDiscountTotal = freezed,Object? shippingTotal = freezed,Object? feeTotal = null,Object? discountTotal = freezed,Object? grandTotal = freezed,Object? isFinal = null,}) {
  return _then(_OrderTotals(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,itemsSubtotal: null == itemsSubtotal ? _self.itemsSubtotal : itemsSubtotal // ignore: cast_nullable_to_non_nullable
as String,productDiscountTotal: null == productDiscountTotal ? _self.productDiscountTotal : productDiscountTotal // ignore: cast_nullable_to_non_nullable
as String,couponDiscountTotal: null == couponDiscountTotal ? _self.couponDiscountTotal : couponDiscountTotal // ignore: cast_nullable_to_non_nullable
as String,itemsTotal: null == itemsTotal ? _self.itemsTotal : itemsTotal // ignore: cast_nullable_to_non_nullable
as String,shippingSubtotal: freezed == shippingSubtotal ? _self.shippingSubtotal : shippingSubtotal // ignore: cast_nullable_to_non_nullable
as String?,shippingDiscountTotal: freezed == shippingDiscountTotal ? _self.shippingDiscountTotal : shippingDiscountTotal // ignore: cast_nullable_to_non_nullable
as String?,shippingTotal: freezed == shippingTotal ? _self.shippingTotal : shippingTotal // ignore: cast_nullable_to_non_nullable
as String?,feeTotal: null == feeTotal ? _self.feeTotal : feeTotal // ignore: cast_nullable_to_non_nullable
as String,discountTotal: freezed == discountTotal ? _self.discountTotal : discountTotal // ignore: cast_nullable_to_non_nullable
as String?,grandTotal: freezed == grandTotal ? _self.grandTotal : grandTotal // ignore: cast_nullable_to_non_nullable
as String?,isFinal: null == isFinal ? _self.isFinal : isFinal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
