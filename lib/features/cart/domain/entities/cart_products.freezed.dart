// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_products.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartProducts {

 List<CartProduct> get items; int get totalShoppingCartProducts;
/// Create a copy of CartProducts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartProductsCopyWith<CartProducts> get copyWith => _$CartProductsCopyWithImpl<CartProducts>(this as CartProducts, _$identity);

  /// Serializes this CartProducts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartProducts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartProducts&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.totalShoppingCartProducts, _this.totalShoppingCartProducts) || other.totalShoppingCartProducts == _this.totalShoppingCartProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartProducts;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.totalShoppingCartProducts);
}

@override
String toString() {
  final _this = this as CartProducts;
  return 'CartProducts(items: ${_this.items}, totalShoppingCartProducts: ${_this.totalShoppingCartProducts})';
}


}

/// @nodoc
abstract mixin class $CartProductsCopyWith<$Res>  {
  factory $CartProductsCopyWith(CartProducts value, $Res Function(CartProducts) _then) = _$CartProductsCopyWithImpl;
@useResult
$Res call({
 List<CartProduct> items, int totalShoppingCartProducts
});




}
/// @nodoc
class _$CartProductsCopyWithImpl<$Res>
    implements $CartProductsCopyWith<$Res> {
  _$CartProductsCopyWithImpl(this._self, this._then);

  final CartProducts _self;
  final $Res Function(CartProducts) _then;

/// Create a copy of CartProducts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalShoppingCartProducts = null,}) {
  return _then(CartProducts(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartProduct>,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CartProducts].
extension CartProductsPatterns on CartProducts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartProducts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartProducts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartProducts value)  $default,){
final _that = this;
switch (_that) {
case _CartProducts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartProducts value)?  $default,){
final _that = this;
switch (_that) {
case _CartProducts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CartProduct> items,  int totalShoppingCartProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartProducts() when $default != null:
return $default(_that.items,_that.totalShoppingCartProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CartProduct> items,  int totalShoppingCartProducts)  $default,) {final _that = this;
switch (_that) {
case _CartProducts():
return $default(_that.items,_that.totalShoppingCartProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CartProduct> items,  int totalShoppingCartProducts)?  $default,) {final _that = this;
switch (_that) {
case _CartProducts() when $default != null:
return $default(_that.items,_that.totalShoppingCartProducts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartProducts implements CartProducts {
  const _CartProducts({ List<CartProduct> items = const <CartProduct>[], this.totalShoppingCartProducts = 0}): _items = items;
  factory _CartProducts.fromJson(Map<String, dynamic> json) => _$CartProductsFromJson(json);

 final  List<CartProduct> _items;
@override@JsonKey() List<CartProduct> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalShoppingCartProducts;

/// Create a copy of CartProducts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartProductsCopyWith<_CartProducts> get copyWith => __$CartProductsCopyWithImpl<_CartProducts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartProductsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartProducts&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.totalShoppingCartProducts, totalShoppingCartProducts) || other.totalShoppingCartProducts == totalShoppingCartProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalShoppingCartProducts);
}

@override
String toString() {
    return 'CartProducts(items: $items, totalShoppingCartProducts: $totalShoppingCartProducts)';
}


}

/// @nodoc
abstract mixin class _$CartProductsCopyWith<$Res> implements $CartProductsCopyWith<$Res> {
  factory _$CartProductsCopyWith(_CartProducts value, $Res Function(_CartProducts) _then) = __$CartProductsCopyWithImpl;
@override @useResult
$Res call({
 List<CartProduct> items, int totalShoppingCartProducts
});




}
/// @nodoc
class __$CartProductsCopyWithImpl<$Res>
    implements _$CartProductsCopyWith<$Res> {
  __$CartProductsCopyWithImpl(this._self, this._then);

  final _CartProducts _self;
  final $Res Function(_CartProducts) _then;

/// Create a copy of CartProducts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalShoppingCartProducts = null,}) {
  return _then(_CartProducts(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartProduct>,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CartProduct {

 int get productId; int get quantity; bool get redirectToProductDetails;
/// Create a copy of CartProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartProductCopyWith<CartProduct> get copyWith => _$CartProductCopyWithImpl<CartProduct>(this as CartProduct, _$identity);

  /// Serializes this CartProduct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartProduct&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.redirectToProductDetails, _this.redirectToProductDetails) || other.redirectToProductDetails == _this.redirectToProductDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartProduct;
  return Object.hash(runtimeType,_this.productId,_this.quantity,_this.redirectToProductDetails);
}

@override
String toString() {
  final _this = this as CartProduct;
  return 'CartProduct(productId: ${_this.productId}, quantity: ${_this.quantity}, redirectToProductDetails: ${_this.redirectToProductDetails})';
}


}

/// @nodoc
abstract mixin class $CartProductCopyWith<$Res>  {
  factory $CartProductCopyWith(CartProduct value, $Res Function(CartProduct) _then) = _$CartProductCopyWithImpl;
@useResult
$Res call({
 int productId, int quantity, bool redirectToProductDetails
});




}
/// @nodoc
class _$CartProductCopyWithImpl<$Res>
    implements $CartProductCopyWith<$Res> {
  _$CartProductCopyWithImpl(this._self, this._then);

  final CartProduct _self;
  final $Res Function(CartProduct) _then;

/// Create a copy of CartProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,Object? redirectToProductDetails = null,}) {
  return _then(CartProduct(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,redirectToProductDetails: null == redirectToProductDetails ? _self.redirectToProductDetails : redirectToProductDetails // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CartProduct].
extension CartProductPatterns on CartProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartProduct value)  $default,){
final _that = this;
switch (_that) {
case _CartProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartProduct value)?  $default,){
final _that = this;
switch (_that) {
case _CartProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  int quantity,  bool redirectToProductDetails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartProduct() when $default != null:
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  int quantity,  bool redirectToProductDetails)  $default,) {final _that = this;
switch (_that) {
case _CartProduct():
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  int quantity,  bool redirectToProductDetails)?  $default,) {final _that = this;
switch (_that) {
case _CartProduct() when $default != null:
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartProduct implements CartProduct {
  const _CartProduct({required this.productId, this.quantity = 0, this.redirectToProductDetails = false});
  factory _CartProduct.fromJson(Map<String, dynamic> json) => _$CartProductFromJson(json);

@override final  int productId;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  bool redirectToProductDetails;

/// Create a copy of CartProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartProductCopyWith<_CartProduct> get copyWith => __$CartProductCopyWithImpl<_CartProduct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartProduct&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.redirectToProductDetails, redirectToProductDetails) || other.redirectToProductDetails == redirectToProductDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,quantity,redirectToProductDetails);
}

@override
String toString() {
    return 'CartProduct(productId: $productId, quantity: $quantity, redirectToProductDetails: $redirectToProductDetails)';
}


}

/// @nodoc
abstract mixin class _$CartProductCopyWith<$Res> implements $CartProductCopyWith<$Res> {
  factory _$CartProductCopyWith(_CartProduct value, $Res Function(_CartProduct) _then) = __$CartProductCopyWithImpl;
@override @useResult
$Res call({
 int productId, int quantity, bool redirectToProductDetails
});




}
/// @nodoc
class __$CartProductCopyWithImpl<$Res>
    implements _$CartProductCopyWith<$Res> {
  __$CartProductCopyWithImpl(this._self, this._then);

  final _CartProduct _self;
  final $Res Function(_CartProduct) _then;

/// Create a copy of CartProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? redirectToProductDetails = null,}) {
  return _then(_CartProduct(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,redirectToProductDetails: null == redirectToProductDetails ? _self.redirectToProductDetails : redirectToProductDetails // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CartProductUpdate {

 int get productId; int get quantity; bool get redirectToProductDetails; int get totalShoppingCartProducts;
/// Create a copy of CartProductUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartProductUpdateCopyWith<CartProductUpdate> get copyWith => _$CartProductUpdateCopyWithImpl<CartProductUpdate>(this as CartProductUpdate, _$identity);

  /// Serializes this CartProductUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartProductUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartProductUpdate&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.redirectToProductDetails, _this.redirectToProductDetails) || other.redirectToProductDetails == _this.redirectToProductDetails)&&(identical(other.totalShoppingCartProducts, _this.totalShoppingCartProducts) || other.totalShoppingCartProducts == _this.totalShoppingCartProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartProductUpdate;
  return Object.hash(runtimeType,_this.productId,_this.quantity,_this.redirectToProductDetails,_this.totalShoppingCartProducts);
}

@override
String toString() {
  final _this = this as CartProductUpdate;
  return 'CartProductUpdate(productId: ${_this.productId}, quantity: ${_this.quantity}, redirectToProductDetails: ${_this.redirectToProductDetails}, totalShoppingCartProducts: ${_this.totalShoppingCartProducts})';
}


}

/// @nodoc
abstract mixin class $CartProductUpdateCopyWith<$Res>  {
  factory $CartProductUpdateCopyWith(CartProductUpdate value, $Res Function(CartProductUpdate) _then) = _$CartProductUpdateCopyWithImpl;
@useResult
$Res call({
 int productId, int quantity, bool redirectToProductDetails, int totalShoppingCartProducts
});




}
/// @nodoc
class _$CartProductUpdateCopyWithImpl<$Res>
    implements $CartProductUpdateCopyWith<$Res> {
  _$CartProductUpdateCopyWithImpl(this._self, this._then);

  final CartProductUpdate _self;
  final $Res Function(CartProductUpdate) _then;

/// Create a copy of CartProductUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,Object? redirectToProductDetails = null,Object? totalShoppingCartProducts = null,}) {
  return _then(CartProductUpdate(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,redirectToProductDetails: null == redirectToProductDetails ? _self.redirectToProductDetails : redirectToProductDetails // ignore: cast_nullable_to_non_nullable
as bool,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CartProductUpdate].
extension CartProductUpdatePatterns on CartProductUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartProductUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartProductUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartProductUpdate value)  $default,){
final _that = this;
switch (_that) {
case _CartProductUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartProductUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _CartProductUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  int quantity,  bool redirectToProductDetails,  int totalShoppingCartProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartProductUpdate() when $default != null:
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails,_that.totalShoppingCartProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  int quantity,  bool redirectToProductDetails,  int totalShoppingCartProducts)  $default,) {final _that = this;
switch (_that) {
case _CartProductUpdate():
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails,_that.totalShoppingCartProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  int quantity,  bool redirectToProductDetails,  int totalShoppingCartProducts)?  $default,) {final _that = this;
switch (_that) {
case _CartProductUpdate() when $default != null:
return $default(_that.productId,_that.quantity,_that.redirectToProductDetails,_that.totalShoppingCartProducts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartProductUpdate implements CartProductUpdate {
  const _CartProductUpdate({required this.productId, required this.quantity, this.redirectToProductDetails = false, required this.totalShoppingCartProducts});
  factory _CartProductUpdate.fromJson(Map<String, dynamic> json) => _$CartProductUpdateFromJson(json);

@override final  int productId;
@override final  int quantity;
@override@JsonKey() final  bool redirectToProductDetails;
@override final  int totalShoppingCartProducts;

/// Create a copy of CartProductUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartProductUpdateCopyWith<_CartProductUpdate> get copyWith => __$CartProductUpdateCopyWithImpl<_CartProductUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartProductUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartProductUpdate&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.redirectToProductDetails, redirectToProductDetails) || other.redirectToProductDetails == redirectToProductDetails)&&(identical(other.totalShoppingCartProducts, totalShoppingCartProducts) || other.totalShoppingCartProducts == totalShoppingCartProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,quantity,redirectToProductDetails,totalShoppingCartProducts);
}

@override
String toString() {
    return 'CartProductUpdate(productId: $productId, quantity: $quantity, redirectToProductDetails: $redirectToProductDetails, totalShoppingCartProducts: $totalShoppingCartProducts)';
}


}

/// @nodoc
abstract mixin class _$CartProductUpdateCopyWith<$Res> implements $CartProductUpdateCopyWith<$Res> {
  factory _$CartProductUpdateCopyWith(_CartProductUpdate value, $Res Function(_CartProductUpdate) _then) = __$CartProductUpdateCopyWithImpl;
@override @useResult
$Res call({
 int productId, int quantity, bool redirectToProductDetails, int totalShoppingCartProducts
});




}
/// @nodoc
class __$CartProductUpdateCopyWithImpl<$Res>
    implements _$CartProductUpdateCopyWith<$Res> {
  __$CartProductUpdateCopyWithImpl(this._self, this._then);

  final _CartProductUpdate _self;
  final $Res Function(_CartProductUpdate) _then;

/// Create a copy of CartProductUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? redirectToProductDetails = null,Object? totalShoppingCartProducts = null,}) {
  return _then(_CartProductUpdate(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,redirectToProductDetails: null == redirectToProductDetails ? _self.redirectToProductDetails : redirectToProductDetails // ignore: cast_nullable_to_non_nullable
as bool,totalShoppingCartProducts: null == totalShoppingCartProducts ? _self.totalShoppingCartProducts : totalShoppingCartProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
