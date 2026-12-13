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
mixin _$Cart implements DiagnosticableTreeMixin {

@JsonKey(fromJson: _lines) List<LineItem> get items; String? get formattedSubTotal;/// Null from a server that does not send `Totals` yet.
@JsonKey(fromJson: _totals) OrderTotals? get totals; num? get totalBeforeShipping; String? get formattedTotalBeforeShipping; num? get amountToOrderMinimum; String? get formattedAmountToOrderMinimum; num? get freeShippingOverAmount; num? get amountToFreeShipping; String? get formattedAmountToFreeShipping; bool get isFreeShipping; int get totalShoppingCartProducts;@JsonKey(fromJson: _texts) List<String> get warnings; bool get isCheckoutAllowed;
/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartCopyWith<Cart> get copyWith => _$CartCopyWithImpl<Cart>(this as Cart, _$identity);

  /// Serializes this Cart to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as Cart;
  properties
    ..add(DiagnosticsProperty('type', 'Cart'))
    ..add(DiagnosticsProperty('items', _this.items))..add(DiagnosticsProperty('formattedSubTotal', _this.formattedSubTotal))..add(DiagnosticsProperty('totals', _this.totals))..add(DiagnosticsProperty('totalBeforeShipping', _this.totalBeforeShipping))..add(DiagnosticsProperty('formattedTotalBeforeShipping', _this.formattedTotalBeforeShipping))..add(DiagnosticsProperty('amountToOrderMinimum', _this.amountToOrderMinimum))..add(DiagnosticsProperty('formattedAmountToOrderMinimum', _this.formattedAmountToOrderMinimum))..add(DiagnosticsProperty('freeShippingOverAmount', _this.freeShippingOverAmount))..add(DiagnosticsProperty('amountToFreeShipping', _this.amountToFreeShipping))..add(DiagnosticsProperty('formattedAmountToFreeShipping', _this.formattedAmountToFreeShipping))..add(DiagnosticsProperty('isFreeShipping', _this.isFreeShipping))..add(DiagnosticsProperty('totalShoppingCartProducts', _this.totalShoppingCartProducts))..add(DiagnosticsProperty('warnings', _this.warnings))..add(DiagnosticsProperty('isCheckoutAllowed', _this.isCheckoutAllowed));
}

@override
bool operator ==(Object other) {
  final _this = this as Cart;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cart&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&(identical(other.totalBeforeShipping, _this.totalBeforeShipping) || other.totalBeforeShipping == _this.totalBeforeShipping)&&(identical(other.formattedTotalBeforeShipping, _this.formattedTotalBeforeShipping) || other.formattedTotalBeforeShipping == _this.formattedTotalBeforeShipping)&&(identical(other.amountToOrderMinimum, _this.amountToOrderMinimum) || other.amountToOrderMinimum == _this.amountToOrderMinimum)&&(identical(other.formattedAmountToOrderMinimum, _this.formattedAmountToOrderMinimum) || other.formattedAmountToOrderMinimum == _this.formattedAmountToOrderMinimum)&&(identical(other.freeShippingOverAmount, _this.freeShippingOverAmount) || other.freeShippingOverAmount == _this.freeShippingOverAmount)&&(identical(other.amountToFreeShipping, _this.amountToFreeShipping) || other.amountToFreeShipping == _this.amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, _this.formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == _this.formattedAmountToFreeShipping)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.totalShoppingCartProducts, _this.totalShoppingCartProducts) || other.totalShoppingCartProducts == _this.totalShoppingCartProducts)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.isCheckoutAllowed, _this.isCheckoutAllowed) || other.isCheckoutAllowed == _this.isCheckoutAllowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Cart;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.formattedSubTotal,_this.totals,_this.totalBeforeShipping,_this.formattedTotalBeforeShipping,_this.amountToOrderMinimum,_this.formattedAmountToOrderMinimum,_this.freeShippingOverAmount,_this.amountToFreeShipping,_this.formattedAmountToFreeShipping,_this.isFreeShipping,_this.totalShoppingCartProducts,const DeepCollectionEquality().hash(_this.warnings),_this.isCheckoutAllowed);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as Cart;
  return 'Cart(items: ${_this.items}, formattedSubTotal: ${_this.formattedSubTotal}, totals: ${_this.totals}, totalBeforeShipping: ${_this.totalBeforeShipping}, formattedTotalBeforeShipping: ${_this.formattedTotalBeforeShipping}, amountToOrderMinimum: ${_this.amountToOrderMinimum}, formattedAmountToOrderMinimum: ${_this.formattedAmountToOrderMinimum}, freeShippingOverAmount: ${_this.freeShippingOverAmount}, amountToFreeShipping: ${_this.amountToFreeShipping}, formattedAmountToFreeShipping: ${_this.formattedAmountToFreeShipping}, isFreeShipping: ${_this.isFreeShipping}, totalShoppingCartProducts: ${_this.totalShoppingCartProducts}, warnings: ${_this.warnings}, isCheckoutAllowed: ${_this.isCheckoutAllowed})';
}


}

/// @nodoc
abstract mixin class $CartCopyWith<$Res>  {
  factory $CartCopyWith(Cart value, $Res Function(Cart) _then) = _$CartCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _lines) List<LineItem> items, String? formattedSubTotal,@JsonKey(fromJson: _totals) OrderTotals? totals, num? totalBeforeShipping, String? formattedTotalBeforeShipping, num? amountToOrderMinimum, String? formattedAmountToOrderMinimum, num? freeShippingOverAmount, num? amountToFreeShipping, String? formattedAmountToFreeShipping, bool isFreeShipping, int totalShoppingCartProducts,@JsonKey(fromJson: _texts) List<String> warnings, bool isCheckoutAllowed
});


$OrderTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class _$CartCopyWithImpl<$Res>
    implements $CartCopyWith<$Res> {
  _$CartCopyWithImpl(this._self, this._then);

  final Cart _self;
  final $Res Function(Cart) _then;

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? formattedSubTotal = freezed,Object? totals = freezed,Object? totalBeforeShipping = freezed,Object? formattedTotalBeforeShipping = freezed,Object? amountToOrderMinimum = freezed,Object? formattedAmountToOrderMinimum = freezed,Object? freeShippingOverAmount = freezed,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? isFreeShipping = null,Object? totalShoppingCartProducts = null,Object? warnings = null,Object? isCheckoutAllowed = null,}) {
  return _then(Cart(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,totalBeforeShipping: freezed == totalBeforeShipping ? _self.totalBeforeShipping : totalBeforeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedTotalBeforeShipping: freezed == formattedTotalBeforeShipping ? _self.formattedTotalBeforeShipping : formattedTotalBeforeShipping // ignore: cast_nullable_to_non_nullable
as String?,amountToOrderMinimum: freezed == amountToOrderMinimum ? _self.amountToOrderMinimum : amountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToOrderMinimum: freezed == formattedAmountToOrderMinimum ? _self.formattedAmountToOrderMinimum : formattedAmountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as String?,freeShippingOverAmount: freezed == freeShippingOverAmount ? _self.freeShippingOverAmount : freeShippingOverAmount // ignore: cast_nullable_to_non_nullable
as num?,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,isCheckoutAllowed: null == isCheckoutAllowed ? _self.isCheckoutAllowed : isCheckoutAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $OrderTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _lines)  List<LineItem> items,  String? formattedSubTotal, @JsonKey(fromJson: _totals)  OrderTotals? totals,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  int totalShoppingCartProducts, @JsonKey(fromJson: _texts)  List<String> warnings,  bool isCheckoutAllowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that.items,_that.formattedSubTotal,_that.totals,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _lines)  List<LineItem> items,  String? formattedSubTotal, @JsonKey(fromJson: _totals)  OrderTotals? totals,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  int totalShoppingCartProducts, @JsonKey(fromJson: _texts)  List<String> warnings,  bool isCheckoutAllowed)  $default,) {final _that = this;
switch (_that) {
case _Cart():
return $default(_that.items,_that.formattedSubTotal,_that.totals,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _lines)  List<LineItem> items,  String? formattedSubTotal, @JsonKey(fromJson: _totals)  OrderTotals? totals,  num? totalBeforeShipping,  String? formattedTotalBeforeShipping,  num? amountToOrderMinimum,  String? formattedAmountToOrderMinimum,  num? freeShippingOverAmount,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  bool isFreeShipping,  int totalShoppingCartProducts, @JsonKey(fromJson: _texts)  List<String> warnings,  bool isCheckoutAllowed)?  $default,) {final _that = this;
switch (_that) {
case _Cart() when $default != null:
return $default(_that.items,_that.formattedSubTotal,_that.totals,_that.totalBeforeShipping,_that.formattedTotalBeforeShipping,_that.amountToOrderMinimum,_that.formattedAmountToOrderMinimum,_that.freeShippingOverAmount,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.isFreeShipping,_that.totalShoppingCartProducts,_that.warnings,_that.isCheckoutAllowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cart extends Cart with DiagnosticableTreeMixin {
  const _Cart({@JsonKey(fromJson: _lines)  List<LineItem> items = const <LineItem>[], this.formattedSubTotal, @JsonKey(fromJson: _totals) this.totals, this.totalBeforeShipping, this.formattedTotalBeforeShipping, this.amountToOrderMinimum, this.formattedAmountToOrderMinimum, this.freeShippingOverAmount, this.amountToFreeShipping, this.formattedAmountToFreeShipping, this.isFreeShipping = false, this.totalShoppingCartProducts = 0, @JsonKey(fromJson: _texts)  List<String> warnings = const <String>[], this.isCheckoutAllowed = false}): _items = items,_warnings = warnings,super._();
  factory _Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);

 final  List<LineItem> _items;
@override@JsonKey(fromJson: _lines) List<LineItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? formattedSubTotal;
/// Null from a server that does not send `Totals` yet.
@override@JsonKey(fromJson: _totals) final  OrderTotals? totals;
@override final  num? totalBeforeShipping;
@override final  String? formattedTotalBeforeShipping;
@override final  num? amountToOrderMinimum;
@override final  String? formattedAmountToOrderMinimum;
@override final  num? freeShippingOverAmount;
@override final  num? amountToFreeShipping;
@override final  String? formattedAmountToFreeShipping;
@override@JsonKey() final  bool isFreeShipping;
@override@JsonKey() final  int totalShoppingCartProducts;
 final  List<String> _warnings;
@override@JsonKey(fromJson: _texts) List<String> get warnings {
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
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Cart'))
    ..add(DiagnosticsProperty('items', items))..add(DiagnosticsProperty('formattedSubTotal', formattedSubTotal))..add(DiagnosticsProperty('totals', totals))..add(DiagnosticsProperty('totalBeforeShipping', totalBeforeShipping))..add(DiagnosticsProperty('formattedTotalBeforeShipping', formattedTotalBeforeShipping))..add(DiagnosticsProperty('amountToOrderMinimum', amountToOrderMinimum))..add(DiagnosticsProperty('formattedAmountToOrderMinimum', formattedAmountToOrderMinimum))..add(DiagnosticsProperty('freeShippingOverAmount', freeShippingOverAmount))..add(DiagnosticsProperty('amountToFreeShipping', amountToFreeShipping))..add(DiagnosticsProperty('formattedAmountToFreeShipping', formattedAmountToFreeShipping))..add(DiagnosticsProperty('isFreeShipping', isFreeShipping))..add(DiagnosticsProperty('totalShoppingCartProducts', totalShoppingCartProducts))..add(DiagnosticsProperty('warnings', warnings))..add(DiagnosticsProperty('isCheckoutAllowed', isCheckoutAllowed));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cart&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.totalBeforeShipping, totalBeforeShipping) || other.totalBeforeShipping == totalBeforeShipping)&&(identical(other.formattedTotalBeforeShipping, formattedTotalBeforeShipping) || other.formattedTotalBeforeShipping == formattedTotalBeforeShipping)&&(identical(other.amountToOrderMinimum, amountToOrderMinimum) || other.amountToOrderMinimum == amountToOrderMinimum)&&(identical(other.formattedAmountToOrderMinimum, formattedAmountToOrderMinimum) || other.formattedAmountToOrderMinimum == formattedAmountToOrderMinimum)&&(identical(other.freeShippingOverAmount, freeShippingOverAmount) || other.freeShippingOverAmount == freeShippingOverAmount)&&(identical(other.amountToFreeShipping, amountToFreeShipping) || other.amountToFreeShipping == amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == formattedAmountToFreeShipping)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.totalShoppingCartProducts, totalShoppingCartProducts) || other.totalShoppingCartProducts == totalShoppingCartProducts)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&(identical(other.isCheckoutAllowed, isCheckoutAllowed) || other.isCheckoutAllowed == isCheckoutAllowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),formattedSubTotal,totals,totalBeforeShipping,formattedTotalBeforeShipping,amountToOrderMinimum,formattedAmountToOrderMinimum,freeShippingOverAmount,amountToFreeShipping,formattedAmountToFreeShipping,isFreeShipping,totalShoppingCartProducts,const DeepCollectionEquality().hash(_warnings),isCheckoutAllowed);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Cart(items: $items, formattedSubTotal: $formattedSubTotal, totals: $totals, totalBeforeShipping: $totalBeforeShipping, formattedTotalBeforeShipping: $formattedTotalBeforeShipping, amountToOrderMinimum: $amountToOrderMinimum, formattedAmountToOrderMinimum: $formattedAmountToOrderMinimum, freeShippingOverAmount: $freeShippingOverAmount, amountToFreeShipping: $amountToFreeShipping, formattedAmountToFreeShipping: $formattedAmountToFreeShipping, isFreeShipping: $isFreeShipping, totalShoppingCartProducts: $totalShoppingCartProducts, warnings: $warnings, isCheckoutAllowed: $isCheckoutAllowed)';
}


}

/// @nodoc
abstract mixin class _$CartCopyWith<$Res> implements $CartCopyWith<$Res> {
  factory _$CartCopyWith(_Cart value, $Res Function(_Cart) _then) = __$CartCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _lines) List<LineItem> items, String? formattedSubTotal,@JsonKey(fromJson: _totals) OrderTotals? totals, num? totalBeforeShipping, String? formattedTotalBeforeShipping, num? amountToOrderMinimum, String? formattedAmountToOrderMinimum, num? freeShippingOverAmount, num? amountToFreeShipping, String? formattedAmountToFreeShipping, bool isFreeShipping, int totalShoppingCartProducts,@JsonKey(fromJson: _texts) List<String> warnings, bool isCheckoutAllowed
});


@override $OrderTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class __$CartCopyWithImpl<$Res>
    implements _$CartCopyWith<$Res> {
  __$CartCopyWithImpl(this._self, this._then);

  final _Cart _self;
  final $Res Function(_Cart) _then;

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? formattedSubTotal = freezed,Object? totals = freezed,Object? totalBeforeShipping = freezed,Object? formattedTotalBeforeShipping = freezed,Object? amountToOrderMinimum = freezed,Object? formattedAmountToOrderMinimum = freezed,Object? freeShippingOverAmount = freezed,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? isFreeShipping = null,Object? totalShoppingCartProducts = null,Object? warnings = null,Object? isCheckoutAllowed = null,}) {
  return _then(_Cart(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,totalBeforeShipping: freezed == totalBeforeShipping ? _self.totalBeforeShipping : totalBeforeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedTotalBeforeShipping: freezed == formattedTotalBeforeShipping ? _self.formattedTotalBeforeShipping : formattedTotalBeforeShipping // ignore: cast_nullable_to_non_nullable
as String?,amountToOrderMinimum: freezed == amountToOrderMinimum ? _self.amountToOrderMinimum : amountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToOrderMinimum: freezed == formattedAmountToOrderMinimum ? _self.formattedAmountToOrderMinimum : formattedAmountToOrderMinimum // ignore: cast_nullable_to_non_nullable
as String?,freeShippingOverAmount: freezed == freeShippingOverAmount ? _self.freeShippingOverAmount : freeShippingOverAmount // ignore: cast_nullable_to_non_nullable
as num?,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,isCheckoutAllowed: null == isCheckoutAllowed ? _self.isCheckoutAllowed : isCheckoutAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Cart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $OrderTotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$LineItem implements DiagnosticableTreeMixin {

@JsonKey(fromJson: _text) String get id;@JsonKey(fromJson: _number) int get variantId; int? get catalogProductId; String? get variantTitle; String? get sku; num? get unitPrice; String? get productSeName;@JsonKey(fromJson: _text) String get productName; Picture? get picture; String? get attributeInfo; String? get formattedUnitPrice; String? get formattedSubTotal; String? get lineSubtotal; String? get lineDiscountTotal; String? get lineTotal; int get quantity; int get orderMinimumQuantity; int? get orderMaximumQuantity;@JsonKey(fromJson: _texts) List<String> get warnings; bool get inStock;
/// Create a copy of LineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineItemCopyWith<LineItem> get copyWith => _$LineItemCopyWithImpl<LineItem>(this as LineItem, _$identity);

  /// Serializes this LineItem to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as LineItem;
  properties
    ..add(DiagnosticsProperty('type', 'LineItem'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('variantId', _this.variantId))..add(DiagnosticsProperty('catalogProductId', _this.catalogProductId))..add(DiagnosticsProperty('variantTitle', _this.variantTitle))..add(DiagnosticsProperty('sku', _this.sku))..add(DiagnosticsProperty('unitPrice', _this.unitPrice))..add(DiagnosticsProperty('productSeName', _this.productSeName))..add(DiagnosticsProperty('productName', _this.productName))..add(DiagnosticsProperty('picture', _this.picture))..add(DiagnosticsProperty('attributeInfo', _this.attributeInfo))..add(DiagnosticsProperty('formattedUnitPrice', _this.formattedUnitPrice))..add(DiagnosticsProperty('formattedSubTotal', _this.formattedSubTotal))..add(DiagnosticsProperty('lineSubtotal', _this.lineSubtotal))..add(DiagnosticsProperty('lineDiscountTotal', _this.lineDiscountTotal))..add(DiagnosticsProperty('lineTotal', _this.lineTotal))..add(DiagnosticsProperty('quantity', _this.quantity))..add(DiagnosticsProperty('orderMinimumQuantity', _this.orderMinimumQuantity))..add(DiagnosticsProperty('orderMaximumQuantity', _this.orderMaximumQuantity))..add(DiagnosticsProperty('warnings', _this.warnings))..add(DiagnosticsProperty('inStock', _this.inStock));
}

@override
bool operator ==(Object other) {
  final _this = this as LineItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.catalogProductId, _this.catalogProductId) || other.catalogProductId == _this.catalogProductId)&&(identical(other.variantTitle, _this.variantTitle) || other.variantTitle == _this.variantTitle)&&(identical(other.sku, _this.sku) || other.sku == _this.sku)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.productSeName, _this.productSeName) || other.productSeName == _this.productSeName)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.picture, _this.picture) || other.picture == _this.picture)&&(identical(other.attributeInfo, _this.attributeInfo) || other.attributeInfo == _this.attributeInfo)&&(identical(other.formattedUnitPrice, _this.formattedUnitPrice) || other.formattedUnitPrice == _this.formattedUnitPrice)&&(identical(other.formattedSubTotal, _this.formattedSubTotal) || other.formattedSubTotal == _this.formattedSubTotal)&&(identical(other.lineSubtotal, _this.lineSubtotal) || other.lineSubtotal == _this.lineSubtotal)&&(identical(other.lineDiscountTotal, _this.lineDiscountTotal) || other.lineDiscountTotal == _this.lineDiscountTotal)&&(identical(other.lineTotal, _this.lineTotal) || other.lineTotal == _this.lineTotal)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.orderMinimumQuantity, _this.orderMinimumQuantity) || other.orderMinimumQuantity == _this.orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, _this.orderMaximumQuantity) || other.orderMaximumQuantity == _this.orderMaximumQuantity)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LineItem;
  return Object.hashAll([runtimeType,_this.id,_this.variantId,_this.catalogProductId,_this.variantTitle,_this.sku,_this.unitPrice,_this.productSeName,_this.productName,_this.picture,_this.attributeInfo,_this.formattedUnitPrice,_this.formattedSubTotal,_this.lineSubtotal,_this.lineDiscountTotal,_this.lineTotal,_this.quantity,_this.orderMinimumQuantity,_this.orderMaximumQuantity,const DeepCollectionEquality().hash(_this.warnings),_this.inStock]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as LineItem;
  return 'LineItem(id: ${_this.id}, variantId: ${_this.variantId}, catalogProductId: ${_this.catalogProductId}, variantTitle: ${_this.variantTitle}, sku: ${_this.sku}, unitPrice: ${_this.unitPrice}, productSeName: ${_this.productSeName}, productName: ${_this.productName}, picture: ${_this.picture}, attributeInfo: ${_this.attributeInfo}, formattedUnitPrice: ${_this.formattedUnitPrice}, formattedSubTotal: ${_this.formattedSubTotal}, lineSubtotal: ${_this.lineSubtotal}, lineDiscountTotal: ${_this.lineDiscountTotal}, lineTotal: ${_this.lineTotal}, quantity: ${_this.quantity}, orderMinimumQuantity: ${_this.orderMinimumQuantity}, orderMaximumQuantity: ${_this.orderMaximumQuantity}, warnings: ${_this.warnings}, inStock: ${_this.inStock})';
}


}

/// @nodoc
abstract mixin class $LineItemCopyWith<$Res>  {
  factory $LineItemCopyWith(LineItem value, $Res Function(LineItem) _then) = _$LineItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _text) String id,@JsonKey(fromJson: _number) int variantId, int? catalogProductId, String? variantTitle, String? sku, num? unitPrice, String? productSeName,@JsonKey(fromJson: _text) String productName, Picture? picture, String? attributeInfo, String? formattedUnitPrice, String? formattedSubTotal, String? lineSubtotal, String? lineDiscountTotal, String? lineTotal, int quantity, int orderMinimumQuantity, int? orderMaximumQuantity,@JsonKey(fromJson: _texts) List<String> warnings, bool inStock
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? variantId = null,Object? catalogProductId = freezed,Object? variantTitle = freezed,Object? sku = freezed,Object? unitPrice = freezed,Object? productSeName = freezed,Object? productName = null,Object? picture = freezed,Object? attributeInfo = freezed,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,Object? lineSubtotal = freezed,Object? lineDiscountTotal = freezed,Object? lineTotal = freezed,Object? quantity = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? warnings = null,Object? inStock = null,}) {
  return _then(LineItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,variantTitle: freezed == variantTitle ? _self.variantTitle : variantTitle // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as num?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,picture: freezed == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as Picture?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,lineSubtotal: freezed == lineSubtotal ? _self.lineSubtotal : lineSubtotal // ignore: cast_nullable_to_non_nullable
as String?,lineDiscountTotal: freezed == lineDiscountTotal ? _self.lineDiscountTotal : lineDiscountTotal // ignore: cast_nullable_to_non_nullable
as String?,lineTotal: freezed == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _text)  String id, @JsonKey(fromJson: _number)  int variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  num? unitPrice,  String? productSeName, @JsonKey(fromJson: _text)  String productName,  Picture? picture,  String? attributeInfo,  String? formattedUnitPrice,  String? formattedSubTotal,  String? lineSubtotal,  String? lineDiscountTotal,  String? lineTotal,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity, @JsonKey(fromJson: _texts)  List<String> warnings,  bool inStock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that.id,_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.unitPrice,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.formattedUnitPrice,_that.formattedSubTotal,_that.lineSubtotal,_that.lineDiscountTotal,_that.lineTotal,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _text)  String id, @JsonKey(fromJson: _number)  int variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  num? unitPrice,  String? productSeName, @JsonKey(fromJson: _text)  String productName,  Picture? picture,  String? attributeInfo,  String? formattedUnitPrice,  String? formattedSubTotal,  String? lineSubtotal,  String? lineDiscountTotal,  String? lineTotal,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity, @JsonKey(fromJson: _texts)  List<String> warnings,  bool inStock)  $default,) {final _that = this;
switch (_that) {
case _LineItem():
return $default(_that.id,_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.unitPrice,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.formattedUnitPrice,_that.formattedSubTotal,_that.lineSubtotal,_that.lineDiscountTotal,_that.lineTotal,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _text)  String id, @JsonKey(fromJson: _number)  int variantId,  int? catalogProductId,  String? variantTitle,  String? sku,  num? unitPrice,  String? productSeName, @JsonKey(fromJson: _text)  String productName,  Picture? picture,  String? attributeInfo,  String? formattedUnitPrice,  String? formattedSubTotal,  String? lineSubtotal,  String? lineDiscountTotal,  String? lineTotal,  int quantity,  int orderMinimumQuantity,  int? orderMaximumQuantity, @JsonKey(fromJson: _texts)  List<String> warnings,  bool inStock)?  $default,) {final _that = this;
switch (_that) {
case _LineItem() when $default != null:
return $default(_that.id,_that.variantId,_that.catalogProductId,_that.variantTitle,_that.sku,_that.unitPrice,_that.productSeName,_that.productName,_that.picture,_that.attributeInfo,_that.formattedUnitPrice,_that.formattedSubTotal,_that.lineSubtotal,_that.lineDiscountTotal,_that.lineTotal,_that.quantity,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.warnings,_that.inStock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LineItem with DiagnosticableTreeMixin implements LineItem {
  const _LineItem({@JsonKey(fromJson: _text) required this.id, @JsonKey(fromJson: _number) this.variantId = 0, this.catalogProductId, this.variantTitle, this.sku, this.unitPrice, this.productSeName, @JsonKey(fromJson: _text) this.productName = '', this.picture, this.attributeInfo, this.formattedUnitPrice, this.formattedSubTotal, this.lineSubtotal, this.lineDiscountTotal, this.lineTotal, this.quantity = 1, this.orderMinimumQuantity = 1, this.orderMaximumQuantity, @JsonKey(fromJson: _texts)  List<String> warnings = const <String>[], this.inStock = true}): _warnings = warnings;
  factory _LineItem.fromJson(Map<String, dynamic> json) => _$LineItemFromJson(json);

@override@JsonKey(fromJson: _text) final  String id;
@override@JsonKey(fromJson: _number) final  int variantId;
@override final  int? catalogProductId;
@override final  String? variantTitle;
@override final  String? sku;
@override final  num? unitPrice;
@override final  String? productSeName;
@override@JsonKey(fromJson: _text) final  String productName;
@override final  Picture? picture;
@override final  String? attributeInfo;
@override final  String? formattedUnitPrice;
@override final  String? formattedSubTotal;
@override final  String? lineSubtotal;
@override final  String? lineDiscountTotal;
@override final  String? lineTotal;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  int orderMinimumQuantity;
@override final  int? orderMaximumQuantity;
 final  List<String> _warnings;
@override@JsonKey(fromJson: _texts) List<String> get warnings {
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
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'LineItem'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('variantId', variantId))..add(DiagnosticsProperty('catalogProductId', catalogProductId))..add(DiagnosticsProperty('variantTitle', variantTitle))..add(DiagnosticsProperty('sku', sku))..add(DiagnosticsProperty('unitPrice', unitPrice))..add(DiagnosticsProperty('productSeName', productSeName))..add(DiagnosticsProperty('productName', productName))..add(DiagnosticsProperty('picture', picture))..add(DiagnosticsProperty('attributeInfo', attributeInfo))..add(DiagnosticsProperty('formattedUnitPrice', formattedUnitPrice))..add(DiagnosticsProperty('formattedSubTotal', formattedSubTotal))..add(DiagnosticsProperty('lineSubtotal', lineSubtotal))..add(DiagnosticsProperty('lineDiscountTotal', lineDiscountTotal))..add(DiagnosticsProperty('lineTotal', lineTotal))..add(DiagnosticsProperty('quantity', quantity))..add(DiagnosticsProperty('orderMinimumQuantity', orderMinimumQuantity))..add(DiagnosticsProperty('orderMaximumQuantity', orderMaximumQuantity))..add(DiagnosticsProperty('warnings', warnings))..add(DiagnosticsProperty('inStock', inStock));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineItem&&(identical(other.id, id) || other.id == id)&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.catalogProductId, catalogProductId) || other.catalogProductId == catalogProductId)&&(identical(other.variantTitle, variantTitle) || other.variantTitle == variantTitle)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.productSeName, productSeName) || other.productSeName == productSeName)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.picture, picture) || other.picture == picture)&&(identical(other.attributeInfo, attributeInfo) || other.attributeInfo == attributeInfo)&&(identical(other.formattedUnitPrice, formattedUnitPrice) || other.formattedUnitPrice == formattedUnitPrice)&&(identical(other.formattedSubTotal, formattedSubTotal) || other.formattedSubTotal == formattedSubTotal)&&(identical(other.lineSubtotal, lineSubtotal) || other.lineSubtotal == lineSubtotal)&&(identical(other.lineDiscountTotal, lineDiscountTotal) || other.lineDiscountTotal == lineDiscountTotal)&&(identical(other.lineTotal, lineTotal) || other.lineTotal == lineTotal)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.orderMinimumQuantity, orderMinimumQuantity) || other.orderMinimumQuantity == orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, orderMaximumQuantity) || other.orderMaximumQuantity == orderMaximumQuantity)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&(identical(other.inStock, inStock) || other.inStock == inStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,variantId,catalogProductId,variantTitle,sku,unitPrice,productSeName,productName,picture,attributeInfo,formattedUnitPrice,formattedSubTotal,lineSubtotal,lineDiscountTotal,lineTotal,quantity,orderMinimumQuantity,orderMaximumQuantity,const DeepCollectionEquality().hash(_warnings),inStock]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'LineItem(id: $id, variantId: $variantId, catalogProductId: $catalogProductId, variantTitle: $variantTitle, sku: $sku, unitPrice: $unitPrice, productSeName: $productSeName, productName: $productName, picture: $picture, attributeInfo: $attributeInfo, formattedUnitPrice: $formattedUnitPrice, formattedSubTotal: $formattedSubTotal, lineSubtotal: $lineSubtotal, lineDiscountTotal: $lineDiscountTotal, lineTotal: $lineTotal, quantity: $quantity, orderMinimumQuantity: $orderMinimumQuantity, orderMaximumQuantity: $orderMaximumQuantity, warnings: $warnings, inStock: $inStock)';
}


}

/// @nodoc
abstract mixin class _$LineItemCopyWith<$Res> implements $LineItemCopyWith<$Res> {
  factory _$LineItemCopyWith(_LineItem value, $Res Function(_LineItem) _then) = __$LineItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _text) String id,@JsonKey(fromJson: _number) int variantId, int? catalogProductId, String? variantTitle, String? sku, num? unitPrice, String? productSeName,@JsonKey(fromJson: _text) String productName, Picture? picture, String? attributeInfo, String? formattedUnitPrice, String? formattedSubTotal, String? lineSubtotal, String? lineDiscountTotal, String? lineTotal, int quantity, int orderMinimumQuantity, int? orderMaximumQuantity,@JsonKey(fromJson: _texts) List<String> warnings, bool inStock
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? variantId = null,Object? catalogProductId = freezed,Object? variantTitle = freezed,Object? sku = freezed,Object? unitPrice = freezed,Object? productSeName = freezed,Object? productName = null,Object? picture = freezed,Object? attributeInfo = freezed,Object? formattedUnitPrice = freezed,Object? formattedSubTotal = freezed,Object? lineSubtotal = freezed,Object? lineDiscountTotal = freezed,Object? lineTotal = freezed,Object? quantity = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? warnings = null,Object? inStock = null,}) {
  return _then(_LineItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,catalogProductId: freezed == catalogProductId ? _self.catalogProductId : catalogProductId // ignore: cast_nullable_to_non_nullable
as int?,variantTitle: freezed == variantTitle ? _self.variantTitle : variantTitle // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as num?,productSeName: freezed == productSeName ? _self.productSeName : productSeName // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,picture: freezed == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as Picture?,attributeInfo: freezed == attributeInfo ? _self.attributeInfo : attributeInfo // ignore: cast_nullable_to_non_nullable
as String?,formattedUnitPrice: freezed == formattedUnitPrice ? _self.formattedUnitPrice : formattedUnitPrice // ignore: cast_nullable_to_non_nullable
as String?,formattedSubTotal: freezed == formattedSubTotal ? _self.formattedSubTotal : formattedSubTotal // ignore: cast_nullable_to_non_nullable
as String?,lineSubtotal: freezed == lineSubtotal ? _self.lineSubtotal : lineSubtotal // ignore: cast_nullable_to_non_nullable
as String?,lineDiscountTotal: freezed == lineDiscountTotal ? _self.lineDiscountTotal : lineDiscountTotal // ignore: cast_nullable_to_non_nullable
as String?,lineTotal: freezed == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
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

// dart format on
