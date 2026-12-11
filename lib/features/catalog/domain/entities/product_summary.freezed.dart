// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSummary {

 int get productId; String get name; String get slug; Brand? get brand; String? get imageUrl; String get price; String get regularPrice; bool get onSale; String get currency; String get availability; String get maxPrice; bool get hasOptions; int? get defaultVariantId; bool get isFreeShipping; bool get markAsNew;
/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSummaryCopyWith<ProductSummary> get copyWith => _$ProductSummaryCopyWithImpl<ProductSummary>(this as ProductSummary, _$identity);

  /// Serializes this ProductSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSummary&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.regularPrice, _this.regularPrice) || other.regularPrice == _this.regularPrice)&&(identical(other.onSale, _this.onSale) || other.onSale == _this.onSale)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.maxPrice, _this.maxPrice) || other.maxPrice == _this.maxPrice)&&(identical(other.hasOptions, _this.hasOptions) || other.hasOptions == _this.hasOptions)&&(identical(other.defaultVariantId, _this.defaultVariantId) || other.defaultVariantId == _this.defaultVariantId)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.markAsNew, _this.markAsNew) || other.markAsNew == _this.markAsNew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductSummary;
  return Object.hash(runtimeType,_this.productId,_this.name,_this.slug,_this.brand,_this.imageUrl,_this.price,_this.regularPrice,_this.onSale,_this.currency,_this.availability,_this.maxPrice,_this.hasOptions,_this.defaultVariantId,_this.isFreeShipping,_this.markAsNew);
}

@override
String toString() {
  final _this = this as ProductSummary;
  return 'ProductSummary(productId: ${_this.productId}, name: ${_this.name}, slug: ${_this.slug}, brand: ${_this.brand}, imageUrl: ${_this.imageUrl}, price: ${_this.price}, regularPrice: ${_this.regularPrice}, onSale: ${_this.onSale}, currency: ${_this.currency}, availability: ${_this.availability}, maxPrice: ${_this.maxPrice}, hasOptions: ${_this.hasOptions}, defaultVariantId: ${_this.defaultVariantId}, isFreeShipping: ${_this.isFreeShipping}, markAsNew: ${_this.markAsNew})';
}


}

/// @nodoc
abstract mixin class $ProductSummaryCopyWith<$Res>  {
  factory $ProductSummaryCopyWith(ProductSummary value, $Res Function(ProductSummary) _then) = _$ProductSummaryCopyWithImpl;
@useResult
$Res call({
 int productId, String name, String slug, Brand? brand, String? imageUrl, String price, String regularPrice, bool onSale, String currency, String availability, String maxPrice, bool hasOptions, int? defaultVariantId, bool isFreeShipping, bool markAsNew
});


$BrandCopyWith<$Res>? get brand;

}
/// @nodoc
class _$ProductSummaryCopyWithImpl<$Res>
    implements $ProductSummaryCopyWith<$Res> {
  _$ProductSummaryCopyWithImpl(this._self, this._then);

  final ProductSummary _self;
  final $Res Function(ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? name = null,Object? slug = null,Object? brand = freezed,Object? imageUrl = freezed,Object? price = null,Object? regularPrice = null,Object? onSale = null,Object? currency = null,Object? availability = null,Object? maxPrice = null,Object? hasOptions = null,Object? defaultVariantId = freezed,Object? isFreeShipping = null,Object? markAsNew = null,}) {
  return _then(ProductSummary(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as Brand?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,regularPrice: null == regularPrice ? _self.regularPrice : regularPrice // ignore: cast_nullable_to_non_nullable
as String,onSale: null == onSale ? _self.onSale : onSale // ignore: cast_nullable_to_non_nullable
as bool,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,maxPrice: null == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as String,hasOptions: null == hasOptions ? _self.hasOptions : hasOptions // ignore: cast_nullable_to_non_nullable
as bool,defaultVariantId: freezed == defaultVariantId ? _self.defaultVariantId : defaultVariantId // ignore: cast_nullable_to_non_nullable
as int?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,markAsNew: null == markAsNew ? _self.markAsNew : markAsNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $BrandCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductSummary].
extension ProductSummaryPatterns on ProductSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSummary value)  $default,){
final _that = this;
switch (_that) {
case _ProductSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String name,  String slug,  Brand? brand,  String? imageUrl,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  String maxPrice,  bool hasOptions,  int? defaultVariantId,  bool isFreeShipping,  bool markAsNew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.productId,_that.name,_that.slug,_that.brand,_that.imageUrl,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.maxPrice,_that.hasOptions,_that.defaultVariantId,_that.isFreeShipping,_that.markAsNew);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String name,  String slug,  Brand? brand,  String? imageUrl,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  String maxPrice,  bool hasOptions,  int? defaultVariantId,  bool isFreeShipping,  bool markAsNew)  $default,) {final _that = this;
switch (_that) {
case _ProductSummary():
return $default(_that.productId,_that.name,_that.slug,_that.brand,_that.imageUrl,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.maxPrice,_that.hasOptions,_that.defaultVariantId,_that.isFreeShipping,_that.markAsNew);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String name,  String slug,  Brand? brand,  String? imageUrl,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  String maxPrice,  bool hasOptions,  int? defaultVariantId,  bool isFreeShipping,  bool markAsNew)?  $default,) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.productId,_that.name,_that.slug,_that.brand,_that.imageUrl,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.maxPrice,_that.hasOptions,_that.defaultVariantId,_that.isFreeShipping,_that.markAsNew);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSummary extends ProductSummary {
  const _ProductSummary({required this.productId, required this.name, required this.slug, this.brand, this.imageUrl, this.price = '', this.regularPrice = '', this.onSale = false, this.currency = '', this.availability = 'IN_STOCK', this.maxPrice = '', this.hasOptions = false, this.defaultVariantId, this.isFreeShipping = false, this.markAsNew = false}): super._();
  factory _ProductSummary.fromJson(Map<String, dynamic> json) => _$ProductSummaryFromJson(json);

@override final  int productId;
@override final  String name;
@override final  String slug;
@override final  Brand? brand;
@override final  String? imageUrl;
@override@JsonKey() final  String price;
@override@JsonKey() final  String regularPrice;
@override@JsonKey() final  bool onSale;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String availability;
@override@JsonKey() final  String maxPrice;
@override@JsonKey() final  bool hasOptions;
@override final  int? defaultVariantId;
@override@JsonKey() final  bool isFreeShipping;
@override@JsonKey() final  bool markAsNew;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSummaryCopyWith<_ProductSummary> get copyWith => __$ProductSummaryCopyWithImpl<_ProductSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSummary&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.price, price) || other.price == price)&&(identical(other.regularPrice, regularPrice) || other.regularPrice == regularPrice)&&(identical(other.onSale, onSale) || other.onSale == onSale)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.hasOptions, hasOptions) || other.hasOptions == hasOptions)&&(identical(other.defaultVariantId, defaultVariantId) || other.defaultVariantId == defaultVariantId)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.markAsNew, markAsNew) || other.markAsNew == markAsNew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,name,slug,brand,imageUrl,price,regularPrice,onSale,currency,availability,maxPrice,hasOptions,defaultVariantId,isFreeShipping,markAsNew);
}

@override
String toString() {
    return 'ProductSummary(productId: $productId, name: $name, slug: $slug, brand: $brand, imageUrl: $imageUrl, price: $price, regularPrice: $regularPrice, onSale: $onSale, currency: $currency, availability: $availability, maxPrice: $maxPrice, hasOptions: $hasOptions, defaultVariantId: $defaultVariantId, isFreeShipping: $isFreeShipping, markAsNew: $markAsNew)';
}


}

/// @nodoc
abstract mixin class _$ProductSummaryCopyWith<$Res> implements $ProductSummaryCopyWith<$Res> {
  factory _$ProductSummaryCopyWith(_ProductSummary value, $Res Function(_ProductSummary) _then) = __$ProductSummaryCopyWithImpl;
@override @useResult
$Res call({
 int productId, String name, String slug, Brand? brand, String? imageUrl, String price, String regularPrice, bool onSale, String currency, String availability, String maxPrice, bool hasOptions, int? defaultVariantId, bool isFreeShipping, bool markAsNew
});


@override $BrandCopyWith<$Res>? get brand;

}
/// @nodoc
class __$ProductSummaryCopyWithImpl<$Res>
    implements _$ProductSummaryCopyWith<$Res> {
  __$ProductSummaryCopyWithImpl(this._self, this._then);

  final _ProductSummary _self;
  final $Res Function(_ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? name = null,Object? slug = null,Object? brand = freezed,Object? imageUrl = freezed,Object? price = null,Object? regularPrice = null,Object? onSale = null,Object? currency = null,Object? availability = null,Object? maxPrice = null,Object? hasOptions = null,Object? defaultVariantId = freezed,Object? isFreeShipping = null,Object? markAsNew = null,}) {
  return _then(_ProductSummary(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as Brand?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,regularPrice: null == regularPrice ? _self.regularPrice : regularPrice // ignore: cast_nullable_to_non_nullable
as String,onSale: null == onSale ? _self.onSale : onSale // ignore: cast_nullable_to_non_nullable
as bool,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,maxPrice: null == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as String,hasOptions: null == hasOptions ? _self.hasOptions : hasOptions // ignore: cast_nullable_to_non_nullable
as bool,defaultVariantId: freezed == defaultVariantId ? _self.defaultVariantId : defaultVariantId // ignore: cast_nullable_to_non_nullable
as int?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,markAsNew: null == markAsNew ? _self.markAsNew : markAsNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $BrandCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}
}

// dart format on
