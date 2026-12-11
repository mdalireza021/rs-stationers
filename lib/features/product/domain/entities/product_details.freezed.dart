// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDetails {

 int get productId; String get name; String get slug; String? get shortDescription; String? get description; Brand? get brand; List<ProductImage> get images; List<Specification> get specifications; List<ProductOption> get options; List<ProductVariant> get variants; int? get selectedVariantId; bool get isFreeShipping; String? get deliveryEstimate; List<String> get tags;
/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsCopyWith<ProductDetails> get copyWith => _$ProductDetailsCopyWithImpl<ProductDetails>(this as ProductDetails, _$identity);

  /// Serializes this ProductDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetails&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&const DeepCollectionEquality().equals(other.images, _this.images)&&const DeepCollectionEquality().equals(other.specifications, _this.specifications)&&const DeepCollectionEquality().equals(other.options, _this.options)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&(identical(other.selectedVariantId, _this.selectedVariantId) || other.selectedVariantId == _this.selectedVariantId)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.deliveryEstimate, _this.deliveryEstimate) || other.deliveryEstimate == _this.deliveryEstimate)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetails;
  return Object.hash(runtimeType,_this.productId,_this.name,_this.slug,_this.shortDescription,_this.description,_this.brand,const DeepCollectionEquality().hash(_this.images),const DeepCollectionEquality().hash(_this.specifications),const DeepCollectionEquality().hash(_this.options),const DeepCollectionEquality().hash(_this.variants),_this.selectedVariantId,_this.isFreeShipping,_this.deliveryEstimate,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as ProductDetails;
  return 'ProductDetails(productId: ${_this.productId}, name: ${_this.name}, slug: ${_this.slug}, shortDescription: ${_this.shortDescription}, description: ${_this.description}, brand: ${_this.brand}, images: ${_this.images}, specifications: ${_this.specifications}, options: ${_this.options}, variants: ${_this.variants}, selectedVariantId: ${_this.selectedVariantId}, isFreeShipping: ${_this.isFreeShipping}, deliveryEstimate: ${_this.deliveryEstimate}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsCopyWith<$Res>  {
  factory $ProductDetailsCopyWith(ProductDetails value, $Res Function(ProductDetails) _then) = _$ProductDetailsCopyWithImpl;
@useResult
$Res call({
 int productId, String name, String slug, String? shortDescription, String? description, Brand? brand, List<ProductImage> images, List<Specification> specifications, List<ProductOption> options, List<ProductVariant> variants, int? selectedVariantId, bool isFreeShipping, String? deliveryEstimate, List<String> tags
});


$BrandCopyWith<$Res>? get brand;

}
/// @nodoc
class _$ProductDetailsCopyWithImpl<$Res>
    implements $ProductDetailsCopyWith<$Res> {
  _$ProductDetailsCopyWithImpl(this._self, this._then);

  final ProductDetails _self;
  final $Res Function(ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? name = null,Object? slug = null,Object? shortDescription = freezed,Object? description = freezed,Object? brand = freezed,Object? images = null,Object? specifications = null,Object? options = null,Object? variants = null,Object? selectedVariantId = freezed,Object? isFreeShipping = null,Object? deliveryEstimate = freezed,Object? tags = null,}) {
  return _then(ProductDetails(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as Brand?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImage>,specifications: null == specifications ? _self.specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<Specification>,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOption>,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<ProductVariant>,selectedVariantId: freezed == selectedVariantId ? _self.selectedVariantId : selectedVariantId // ignore: cast_nullable_to_non_nullable
as int?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,deliveryEstimate: freezed == deliveryEstimate ? _self.deliveryEstimate : deliveryEstimate // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ProductDetails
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


/// Adds pattern-matching-related methods to [ProductDetails].
extension ProductDetailsPatterns on ProductDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetails value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetails value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String name,  String slug,  String? shortDescription,  String? description,  Brand? brand,  List<ProductImage> images,  List<Specification> specifications,  List<ProductOption> options,  List<ProductVariant> variants,  int? selectedVariantId,  bool isFreeShipping,  String? deliveryEstimate,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.productId,_that.name,_that.slug,_that.shortDescription,_that.description,_that.brand,_that.images,_that.specifications,_that.options,_that.variants,_that.selectedVariantId,_that.isFreeShipping,_that.deliveryEstimate,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String name,  String slug,  String? shortDescription,  String? description,  Brand? brand,  List<ProductImage> images,  List<Specification> specifications,  List<ProductOption> options,  List<ProductVariant> variants,  int? selectedVariantId,  bool isFreeShipping,  String? deliveryEstimate,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _ProductDetails():
return $default(_that.productId,_that.name,_that.slug,_that.shortDescription,_that.description,_that.brand,_that.images,_that.specifications,_that.options,_that.variants,_that.selectedVariantId,_that.isFreeShipping,_that.deliveryEstimate,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String name,  String slug,  String? shortDescription,  String? description,  Brand? brand,  List<ProductImage> images,  List<Specification> specifications,  List<ProductOption> options,  List<ProductVariant> variants,  int? selectedVariantId,  bool isFreeShipping,  String? deliveryEstimate,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.productId,_that.name,_that.slug,_that.shortDescription,_that.description,_that.brand,_that.images,_that.specifications,_that.options,_that.variants,_that.selectedVariantId,_that.isFreeShipping,_that.deliveryEstimate,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetails implements ProductDetails {
  const _ProductDetails({required this.productId, required this.name, required this.slug, this.shortDescription, this.description, this.brand,  List<ProductImage> images = const <ProductImage>[],  List<Specification> specifications = const <Specification>[],  List<ProductOption> options = const <ProductOption>[],  List<ProductVariant> variants = const <ProductVariant>[], this.selectedVariantId, this.isFreeShipping = false, this.deliveryEstimate,  List<String> tags = const <String>[]}): _images = images,_specifications = specifications,_options = options,_variants = variants,_tags = tags;
  factory _ProductDetails.fromJson(Map<String, dynamic> json) => _$ProductDetailsFromJson(json);

@override final  int productId;
@override final  String name;
@override final  String slug;
@override final  String? shortDescription;
@override final  String? description;
@override final  Brand? brand;
 final  List<ProductImage> _images;
@override@JsonKey() List<ProductImage> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<Specification> _specifications;
@override@JsonKey() List<Specification> get specifications {
  if (_specifications is EqualUnmodifiableListView) return _specifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specifications);
}

 final  List<ProductOption> _options;
@override@JsonKey() List<ProductOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<ProductVariant> _variants;
@override@JsonKey() List<ProductVariant> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

@override final  int? selectedVariantId;
@override@JsonKey() final  bool isFreeShipping;
@override final  String? deliveryEstimate;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsCopyWith<_ProductDetails> get copyWith => __$ProductDetailsCopyWithImpl<_ProductDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetails&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.specifications, _specifications)&&const DeepCollectionEquality().equals(other.options, _options)&&const DeepCollectionEquality().equals(other.variants, _variants)&&(identical(other.selectedVariantId, selectedVariantId) || other.selectedVariantId == selectedVariantId)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.deliveryEstimate, deliveryEstimate) || other.deliveryEstimate == deliveryEstimate)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,name,slug,shortDescription,description,brand,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_specifications),const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_variants),selectedVariantId,isFreeShipping,deliveryEstimate,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'ProductDetails(productId: $productId, name: $name, slug: $slug, shortDescription: $shortDescription, description: $description, brand: $brand, images: $images, specifications: $specifications, options: $options, variants: $variants, selectedVariantId: $selectedVariantId, isFreeShipping: $isFreeShipping, deliveryEstimate: $deliveryEstimate, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsCopyWith<$Res> implements $ProductDetailsCopyWith<$Res> {
  factory _$ProductDetailsCopyWith(_ProductDetails value, $Res Function(_ProductDetails) _then) = __$ProductDetailsCopyWithImpl;
@override @useResult
$Res call({
 int productId, String name, String slug, String? shortDescription, String? description, Brand? brand, List<ProductImage> images, List<Specification> specifications, List<ProductOption> options, List<ProductVariant> variants, int? selectedVariantId, bool isFreeShipping, String? deliveryEstimate, List<String> tags
});


@override $BrandCopyWith<$Res>? get brand;

}
/// @nodoc
class __$ProductDetailsCopyWithImpl<$Res>
    implements _$ProductDetailsCopyWith<$Res> {
  __$ProductDetailsCopyWithImpl(this._self, this._then);

  final _ProductDetails _self;
  final $Res Function(_ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? name = null,Object? slug = null,Object? shortDescription = freezed,Object? description = freezed,Object? brand = freezed,Object? images = null,Object? specifications = null,Object? options = null,Object? variants = null,Object? selectedVariantId = freezed,Object? isFreeShipping = null,Object? deliveryEstimate = freezed,Object? tags = null,}) {
  return _then(_ProductDetails(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as Brand?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImage>,specifications: null == specifications ? _self._specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<Specification>,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOption>,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<ProductVariant>,selectedVariantId: freezed == selectedVariantId ? _self.selectedVariantId : selectedVariantId // ignore: cast_nullable_to_non_nullable
as int?,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,deliveryEstimate: freezed == deliveryEstimate ? _self.deliveryEstimate : deliveryEstimate // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ProductDetails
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


/// @nodoc
mixin _$ProductVariant {

 int get variantId; String get sku; List<int> get optionIds; String get price; String get regularPrice; bool get onSale; String get currency; String get availability; List<ProductImage> get images; int get minQuantity; int get maxQuantity;
/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductVariantCopyWith<ProductVariant> get copyWith => _$ProductVariantCopyWithImpl<ProductVariant>(this as ProductVariant, _$identity);

  /// Serializes this ProductVariant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductVariant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductVariant&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.sku, _this.sku) || other.sku == _this.sku)&&const DeepCollectionEquality().equals(other.optionIds, _this.optionIds)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.regularPrice, _this.regularPrice) || other.regularPrice == _this.regularPrice)&&(identical(other.onSale, _this.onSale) || other.onSale == _this.onSale)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.minQuantity, _this.minQuantity) || other.minQuantity == _this.minQuantity)&&(identical(other.maxQuantity, _this.maxQuantity) || other.maxQuantity == _this.maxQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductVariant;
  return Object.hash(runtimeType,_this.variantId,_this.sku,const DeepCollectionEquality().hash(_this.optionIds),_this.price,_this.regularPrice,_this.onSale,_this.currency,_this.availability,const DeepCollectionEquality().hash(_this.images),_this.minQuantity,_this.maxQuantity);
}

@override
String toString() {
  final _this = this as ProductVariant;
  return 'ProductVariant(variantId: ${_this.variantId}, sku: ${_this.sku}, optionIds: ${_this.optionIds}, price: ${_this.price}, regularPrice: ${_this.regularPrice}, onSale: ${_this.onSale}, currency: ${_this.currency}, availability: ${_this.availability}, images: ${_this.images}, minQuantity: ${_this.minQuantity}, maxQuantity: ${_this.maxQuantity})';
}


}

/// @nodoc
abstract mixin class $ProductVariantCopyWith<$Res>  {
  factory $ProductVariantCopyWith(ProductVariant value, $Res Function(ProductVariant) _then) = _$ProductVariantCopyWithImpl;
@useResult
$Res call({
 int variantId, String sku, List<int> optionIds, String price, String regularPrice, bool onSale, String currency, String availability, List<ProductImage> images, int minQuantity, int maxQuantity
});




}
/// @nodoc
class _$ProductVariantCopyWithImpl<$Res>
    implements $ProductVariantCopyWith<$Res> {
  _$ProductVariantCopyWithImpl(this._self, this._then);

  final ProductVariant _self;
  final $Res Function(ProductVariant) _then;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variantId = null,Object? sku = null,Object? optionIds = null,Object? price = null,Object? regularPrice = null,Object? onSale = null,Object? currency = null,Object? availability = null,Object? images = null,Object? minQuantity = null,Object? maxQuantity = null,}) {
  return _then(ProductVariant(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,optionIds: null == optionIds ? _self.optionIds : optionIds // ignore: cast_nullable_to_non_nullable
as List<int>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,regularPrice: null == regularPrice ? _self.regularPrice : regularPrice // ignore: cast_nullable_to_non_nullable
as String,onSale: null == onSale ? _self.onSale : onSale // ignore: cast_nullable_to_non_nullable
as bool,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImage>,minQuantity: null == minQuantity ? _self.minQuantity : minQuantity // ignore: cast_nullable_to_non_nullable
as int,maxQuantity: null == maxQuantity ? _self.maxQuantity : maxQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductVariant].
extension ProductVariantPatterns on ProductVariant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductVariant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductVariant value)  $default,){
final _that = this;
switch (_that) {
case _ProductVariant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductVariant value)?  $default,){
final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int variantId,  String sku,  List<int> optionIds,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  List<ProductImage> images,  int minQuantity,  int maxQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
return $default(_that.variantId,_that.sku,_that.optionIds,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.images,_that.minQuantity,_that.maxQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int variantId,  String sku,  List<int> optionIds,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  List<ProductImage> images,  int minQuantity,  int maxQuantity)  $default,) {final _that = this;
switch (_that) {
case _ProductVariant():
return $default(_that.variantId,_that.sku,_that.optionIds,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.images,_that.minQuantity,_that.maxQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int variantId,  String sku,  List<int> optionIds,  String price,  String regularPrice,  bool onSale,  String currency,  String availability,  List<ProductImage> images,  int minQuantity,  int maxQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
return $default(_that.variantId,_that.sku,_that.optionIds,_that.price,_that.regularPrice,_that.onSale,_that.currency,_that.availability,_that.images,_that.minQuantity,_that.maxQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductVariant extends ProductVariant {
  const _ProductVariant({required this.variantId, this.sku = '',  List<int> optionIds = const <int>[], this.price = '', this.regularPrice = '', this.onSale = false, this.currency = '', this.availability = 'IN_STOCK',  List<ProductImage> images = const <ProductImage>[], this.minQuantity = 0, this.maxQuantity = 0}): _optionIds = optionIds,_images = images,super._();
  factory _ProductVariant.fromJson(Map<String, dynamic> json) => _$ProductVariantFromJson(json);

@override final  int variantId;
@override@JsonKey() final  String sku;
 final  List<int> _optionIds;
@override@JsonKey() List<int> get optionIds {
  if (_optionIds is EqualUnmodifiableListView) return _optionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionIds);
}

@override@JsonKey() final  String price;
@override@JsonKey() final  String regularPrice;
@override@JsonKey() final  bool onSale;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String availability;
 final  List<ProductImage> _images;
@override@JsonKey() List<ProductImage> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey() final  int minQuantity;
@override@JsonKey() final  int maxQuantity;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductVariantCopyWith<_ProductVariant> get copyWith => __$ProductVariantCopyWithImpl<_ProductVariant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductVariantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductVariant&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.sku, sku) || other.sku == sku)&&const DeepCollectionEquality().equals(other.optionIds, _optionIds)&&(identical(other.price, price) || other.price == price)&&(identical(other.regularPrice, regularPrice) || other.regularPrice == regularPrice)&&(identical(other.onSale, onSale) || other.onSale == onSale)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.availability, availability) || other.availability == availability)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.minQuantity, minQuantity) || other.minQuantity == minQuantity)&&(identical(other.maxQuantity, maxQuantity) || other.maxQuantity == maxQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,variantId,sku,const DeepCollectionEquality().hash(_optionIds),price,regularPrice,onSale,currency,availability,const DeepCollectionEquality().hash(_images),minQuantity,maxQuantity);
}

@override
String toString() {
    return 'ProductVariant(variantId: $variantId, sku: $sku, optionIds: $optionIds, price: $price, regularPrice: $regularPrice, onSale: $onSale, currency: $currency, availability: $availability, images: $images, minQuantity: $minQuantity, maxQuantity: $maxQuantity)';
}


}

/// @nodoc
abstract mixin class _$ProductVariantCopyWith<$Res> implements $ProductVariantCopyWith<$Res> {
  factory _$ProductVariantCopyWith(_ProductVariant value, $Res Function(_ProductVariant) _then) = __$ProductVariantCopyWithImpl;
@override @useResult
$Res call({
 int variantId, String sku, List<int> optionIds, String price, String regularPrice, bool onSale, String currency, String availability, List<ProductImage> images, int minQuantity, int maxQuantity
});




}
/// @nodoc
class __$ProductVariantCopyWithImpl<$Res>
    implements _$ProductVariantCopyWith<$Res> {
  __$ProductVariantCopyWithImpl(this._self, this._then);

  final _ProductVariant _self;
  final $Res Function(_ProductVariant) _then;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variantId = null,Object? sku = null,Object? optionIds = null,Object? price = null,Object? regularPrice = null,Object? onSale = null,Object? currency = null,Object? availability = null,Object? images = null,Object? minQuantity = null,Object? maxQuantity = null,}) {
  return _then(_ProductVariant(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,optionIds: null == optionIds ? _self._optionIds : optionIds // ignore: cast_nullable_to_non_nullable
as List<int>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,regularPrice: null == regularPrice ? _self.regularPrice : regularPrice // ignore: cast_nullable_to_non_nullable
as String,onSale: null == onSale ? _self.onSale : onSale // ignore: cast_nullable_to_non_nullable
as bool,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImage>,minQuantity: null == minQuantity ? _self.minQuantity : minQuantity // ignore: cast_nullable_to_non_nullable
as int,maxQuantity: null == maxQuantity ? _self.maxQuantity : maxQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ProductOption {

 int get attributeId; String get name; List<OptionValue> get values;
/// Create a copy of ProductOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductOptionCopyWith<ProductOption> get copyWith => _$ProductOptionCopyWithImpl<ProductOption>(this as ProductOption, _$identity);

  /// Serializes this ProductOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductOption&&(identical(other.attributeId, _this.attributeId) || other.attributeId == _this.attributeId)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductOption;
  return Object.hash(runtimeType,_this.attributeId,_this.name,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as ProductOption;
  return 'ProductOption(attributeId: ${_this.attributeId}, name: ${_this.name}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $ProductOptionCopyWith<$Res>  {
  factory $ProductOptionCopyWith(ProductOption value, $Res Function(ProductOption) _then) = _$ProductOptionCopyWithImpl;
@useResult
$Res call({
 int attributeId, String name, List<OptionValue> values
});




}
/// @nodoc
class _$ProductOptionCopyWithImpl<$Res>
    implements $ProductOptionCopyWith<$Res> {
  _$ProductOptionCopyWithImpl(this._self, this._then);

  final ProductOption _self;
  final $Res Function(ProductOption) _then;

/// Create a copy of ProductOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attributeId = null,Object? name = null,Object? values = null,}) {
  return _then(ProductOption(
attributeId: null == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<OptionValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductOption].
extension ProductOptionPatterns on ProductOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductOption value)  $default,){
final _that = this;
switch (_that) {
case _ProductOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductOption value)?  $default,){
final _that = this;
switch (_that) {
case _ProductOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int attributeId,  String name,  List<OptionValue> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductOption() when $default != null:
return $default(_that.attributeId,_that.name,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int attributeId,  String name,  List<OptionValue> values)  $default,) {final _that = this;
switch (_that) {
case _ProductOption():
return $default(_that.attributeId,_that.name,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int attributeId,  String name,  List<OptionValue> values)?  $default,) {final _that = this;
switch (_that) {
case _ProductOption() when $default != null:
return $default(_that.attributeId,_that.name,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductOption implements ProductOption {
  const _ProductOption({required this.attributeId, required this.name,  List<OptionValue> values = const <OptionValue>[]}): _values = values;
  factory _ProductOption.fromJson(Map<String, dynamic> json) => _$ProductOptionFromJson(json);

@override final  int attributeId;
@override final  String name;
 final  List<OptionValue> _values;
@override@JsonKey() List<OptionValue> get values {
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_values);
}


/// Create a copy of ProductOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductOptionCopyWith<_ProductOption> get copyWith => __$ProductOptionCopyWithImpl<_ProductOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductOption&&(identical(other.attributeId, attributeId) || other.attributeId == attributeId)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,attributeId,name,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'ProductOption(attributeId: $attributeId, name: $name, values: $values)';
}


}

/// @nodoc
abstract mixin class _$ProductOptionCopyWith<$Res> implements $ProductOptionCopyWith<$Res> {
  factory _$ProductOptionCopyWith(_ProductOption value, $Res Function(_ProductOption) _then) = __$ProductOptionCopyWithImpl;
@override @useResult
$Res call({
 int attributeId, String name, List<OptionValue> values
});




}
/// @nodoc
class __$ProductOptionCopyWithImpl<$Res>
    implements _$ProductOptionCopyWith<$Res> {
  __$ProductOptionCopyWithImpl(this._self, this._then);

  final _ProductOption _self;
  final $Res Function(_ProductOption) _then;

/// Create a copy of ProductOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attributeId = null,Object? name = null,Object? values = null,}) {
  return _then(_ProductOption(
attributeId: null == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<OptionValue>,
  ));
}


}


/// @nodoc
mixin _$OptionValue {

 int get optionId; String get value; String? get swatchHex;
/// Create a copy of OptionValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionValueCopyWith<OptionValue> get copyWith => _$OptionValueCopyWithImpl<OptionValue>(this as OptionValue, _$identity);

  /// Serializes this OptionValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OptionValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionValue&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.swatchHex, _this.swatchHex) || other.swatchHex == _this.swatchHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OptionValue;
  return Object.hash(runtimeType,_this.optionId,_this.value,_this.swatchHex);
}

@override
String toString() {
  final _this = this as OptionValue;
  return 'OptionValue(optionId: ${_this.optionId}, value: ${_this.value}, swatchHex: ${_this.swatchHex})';
}


}

/// @nodoc
abstract mixin class $OptionValueCopyWith<$Res>  {
  factory $OptionValueCopyWith(OptionValue value, $Res Function(OptionValue) _then) = _$OptionValueCopyWithImpl;
@useResult
$Res call({
 int optionId, String value, String? swatchHex
});




}
/// @nodoc
class _$OptionValueCopyWithImpl<$Res>
    implements $OptionValueCopyWith<$Res> {
  _$OptionValueCopyWithImpl(this._self, this._then);

  final OptionValue _self;
  final $Res Function(OptionValue) _then;

/// Create a copy of OptionValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = null,Object? value = null,Object? swatchHex = freezed,}) {
  return _then(OptionValue(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,swatchHex: freezed == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionValue].
extension OptionValuePatterns on OptionValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionValue value)  $default,){
final _that = this;
switch (_that) {
case _OptionValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionValue value)?  $default,){
final _that = this;
switch (_that) {
case _OptionValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int optionId,  String value,  String? swatchHex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionValue() when $default != null:
return $default(_that.optionId,_that.value,_that.swatchHex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int optionId,  String value,  String? swatchHex)  $default,) {final _that = this;
switch (_that) {
case _OptionValue():
return $default(_that.optionId,_that.value,_that.swatchHex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int optionId,  String value,  String? swatchHex)?  $default,) {final _that = this;
switch (_that) {
case _OptionValue() when $default != null:
return $default(_that.optionId,_that.value,_that.swatchHex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OptionValue implements OptionValue {
  const _OptionValue({required this.optionId, required this.value, this.swatchHex});
  factory _OptionValue.fromJson(Map<String, dynamic> json) => _$OptionValueFromJson(json);

@override final  int optionId;
@override final  String value;
@override final  String? swatchHex;

/// Create a copy of OptionValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionValueCopyWith<_OptionValue> get copyWith => __$OptionValueCopyWithImpl<_OptionValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OptionValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionValue&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.value, value) || other.value == value)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,optionId,value,swatchHex);
}

@override
String toString() {
    return 'OptionValue(optionId: $optionId, value: $value, swatchHex: $swatchHex)';
}


}

/// @nodoc
abstract mixin class _$OptionValueCopyWith<$Res> implements $OptionValueCopyWith<$Res> {
  factory _$OptionValueCopyWith(_OptionValue value, $Res Function(_OptionValue) _then) = __$OptionValueCopyWithImpl;
@override @useResult
$Res call({
 int optionId, String value, String? swatchHex
});




}
/// @nodoc
class __$OptionValueCopyWithImpl<$Res>
    implements _$OptionValueCopyWith<$Res> {
  __$OptionValueCopyWithImpl(this._self, this._then);

  final _OptionValue _self;
  final $Res Function(_OptionValue) _then;

/// Create a copy of OptionValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = null,Object? value = null,Object? swatchHex = freezed,}) {
  return _then(_OptionValue(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,swatchHex: freezed == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductImage {

 String get url; String? get fullSizeUrl; String? get altText;
/// Create a copy of ProductImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductImageCopyWith<ProductImage> get copyWith => _$ProductImageCopyWithImpl<ProductImage>(this as ProductImage, _$identity);

  /// Serializes this ProductImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductImage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductImage&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.fullSizeUrl, _this.fullSizeUrl) || other.fullSizeUrl == _this.fullSizeUrl)&&(identical(other.altText, _this.altText) || other.altText == _this.altText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductImage;
  return Object.hash(runtimeType,_this.url,_this.fullSizeUrl,_this.altText);
}

@override
String toString() {
  final _this = this as ProductImage;
  return 'ProductImage(url: ${_this.url}, fullSizeUrl: ${_this.fullSizeUrl}, altText: ${_this.altText})';
}


}

/// @nodoc
abstract mixin class $ProductImageCopyWith<$Res>  {
  factory $ProductImageCopyWith(ProductImage value, $Res Function(ProductImage) _then) = _$ProductImageCopyWithImpl;
@useResult
$Res call({
 String url, String? fullSizeUrl, String? altText
});




}
/// @nodoc
class _$ProductImageCopyWithImpl<$Res>
    implements $ProductImageCopyWith<$Res> {
  _$ProductImageCopyWithImpl(this._self, this._then);

  final ProductImage _self;
  final $Res Function(ProductImage) _then;

/// Create a copy of ProductImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? fullSizeUrl = freezed,Object? altText = freezed,}) {
  return _then(ProductImage(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,fullSizeUrl: freezed == fullSizeUrl ? _self.fullSizeUrl : fullSizeUrl // ignore: cast_nullable_to_non_nullable
as String?,altText: freezed == altText ? _self.altText : altText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductImage].
extension ProductImagePatterns on ProductImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductImage value)  $default,){
final _that = this;
switch (_that) {
case _ProductImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductImage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String? fullSizeUrl,  String? altText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductImage() when $default != null:
return $default(_that.url,_that.fullSizeUrl,_that.altText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String? fullSizeUrl,  String? altText)  $default,) {final _that = this;
switch (_that) {
case _ProductImage():
return $default(_that.url,_that.fullSizeUrl,_that.altText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String? fullSizeUrl,  String? altText)?  $default,) {final _that = this;
switch (_that) {
case _ProductImage() when $default != null:
return $default(_that.url,_that.fullSizeUrl,_that.altText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductImage implements ProductImage {
  const _ProductImage({required this.url, this.fullSizeUrl, this.altText});
  factory _ProductImage.fromJson(Map<String, dynamic> json) => _$ProductImageFromJson(json);

@override final  String url;
@override final  String? fullSizeUrl;
@override final  String? altText;

/// Create a copy of ProductImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductImageCopyWith<_ProductImage> get copyWith => __$ProductImageCopyWithImpl<_ProductImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductImageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductImage&&(identical(other.url, url) || other.url == url)&&(identical(other.fullSizeUrl, fullSizeUrl) || other.fullSizeUrl == fullSizeUrl)&&(identical(other.altText, altText) || other.altText == altText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,fullSizeUrl,altText);
}

@override
String toString() {
    return 'ProductImage(url: $url, fullSizeUrl: $fullSizeUrl, altText: $altText)';
}


}

/// @nodoc
abstract mixin class _$ProductImageCopyWith<$Res> implements $ProductImageCopyWith<$Res> {
  factory _$ProductImageCopyWith(_ProductImage value, $Res Function(_ProductImage) _then) = __$ProductImageCopyWithImpl;
@override @useResult
$Res call({
 String url, String? fullSizeUrl, String? altText
});




}
/// @nodoc
class __$ProductImageCopyWithImpl<$Res>
    implements _$ProductImageCopyWith<$Res> {
  __$ProductImageCopyWithImpl(this._self, this._then);

  final _ProductImage _self;
  final $Res Function(_ProductImage) _then;

/// Create a copy of ProductImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? fullSizeUrl = freezed,Object? altText = freezed,}) {
  return _then(_ProductImage(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,fullSizeUrl: freezed == fullSizeUrl ? _self.fullSizeUrl : fullSizeUrl // ignore: cast_nullable_to_non_nullable
as String?,altText: freezed == altText ? _self.altText : altText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Specification {

 String get name; String? get unit; List<String> get values;
/// Create a copy of Specification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpecificationCopyWith<Specification> get copyWith => _$SpecificationCopyWithImpl<Specification>(this as Specification, _$identity);

  /// Serializes this Specification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Specification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Specification&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Specification;
  return Object.hash(runtimeType,_this.name,_this.unit,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as Specification;
  return 'Specification(name: ${_this.name}, unit: ${_this.unit}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $SpecificationCopyWith<$Res>  {
  factory $SpecificationCopyWith(Specification value, $Res Function(Specification) _then) = _$SpecificationCopyWithImpl;
@useResult
$Res call({
 String name, String? unit, List<String> values
});




}
/// @nodoc
class _$SpecificationCopyWithImpl<$Res>
    implements $SpecificationCopyWith<$Res> {
  _$SpecificationCopyWithImpl(this._self, this._then);

  final Specification _self;
  final $Res Function(Specification) _then;

/// Create a copy of Specification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? unit = freezed,Object? values = null,}) {
  return _then(Specification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Specification].
extension SpecificationPatterns on Specification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Specification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Specification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Specification value)  $default,){
final _that = this;
switch (_that) {
case _Specification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Specification value)?  $default,){
final _that = this;
switch (_that) {
case _Specification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? unit,  List<String> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Specification() when $default != null:
return $default(_that.name,_that.unit,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? unit,  List<String> values)  $default,) {final _that = this;
switch (_that) {
case _Specification():
return $default(_that.name,_that.unit,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? unit,  List<String> values)?  $default,) {final _that = this;
switch (_that) {
case _Specification() when $default != null:
return $default(_that.name,_that.unit,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Specification extends Specification {
  const _Specification({required this.name, this.unit,  List<String> values = const <String>[]}): _values = values,super._();
  factory _Specification.fromJson(Map<String, dynamic> json) => _$SpecificationFromJson(json);

@override final  String name;
@override final  String? unit;
 final  List<String> _values;
@override@JsonKey() List<String> get values {
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_values);
}


/// Create a copy of Specification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpecificationCopyWith<_Specification> get copyWith => __$SpecificationCopyWithImpl<_Specification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpecificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Specification&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,unit,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'Specification(name: $name, unit: $unit, values: $values)';
}


}

/// @nodoc
abstract mixin class _$SpecificationCopyWith<$Res> implements $SpecificationCopyWith<$Res> {
  factory _$SpecificationCopyWith(_Specification value, $Res Function(_Specification) _then) = __$SpecificationCopyWithImpl;
@override @useResult
$Res call({
 String name, String? unit, List<String> values
});




}
/// @nodoc
class __$SpecificationCopyWithImpl<$Res>
    implements _$SpecificationCopyWith<$Res> {
  __$SpecificationCopyWithImpl(this._self, this._then);

  final _Specification _self;
  final $Res Function(_Specification) _then;

/// Create a copy of Specification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? unit = freezed,Object? values = null,}) {
  return _then(_Specification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
