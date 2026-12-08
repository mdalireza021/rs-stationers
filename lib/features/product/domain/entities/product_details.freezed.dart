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
mixin _$ProductOffer {

 String? get sku; num? get price; String? get formattedPrice; num? get oldPrice; String? get formattedOldPrice; num? get discount; String? get formattedDiscountValue; bool get inStock; int? get stockQuantity; String? get stockAvailability; Picture? get defaultPictureModel; bool get isSelectionComplete; List<int> get missingAttributeIds;
/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductOfferCopyWith<ProductOffer> get copyWith => _$ProductOfferCopyWithImpl<ProductOffer>(this as ProductOffer, _$identity);

  /// Serializes this ProductOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductOffer&&(identical(other.sku, _this.sku) || other.sku == _this.sku)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.formattedPrice, _this.formattedPrice) || other.formattedPrice == _this.formattedPrice)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.formattedOldPrice, _this.formattedOldPrice) || other.formattedOldPrice == _this.formattedOldPrice)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.formattedDiscountValue, _this.formattedDiscountValue) || other.formattedDiscountValue == _this.formattedDiscountValue)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock)&&(identical(other.stockQuantity, _this.stockQuantity) || other.stockQuantity == _this.stockQuantity)&&(identical(other.stockAvailability, _this.stockAvailability) || other.stockAvailability == _this.stockAvailability)&&(identical(other.defaultPictureModel, _this.defaultPictureModel) || other.defaultPictureModel == _this.defaultPictureModel)&&(identical(other.isSelectionComplete, _this.isSelectionComplete) || other.isSelectionComplete == _this.isSelectionComplete)&&const DeepCollectionEquality().equals(other.missingAttributeIds, _this.missingAttributeIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductOffer;
  return Object.hash(runtimeType,_this.sku,_this.price,_this.formattedPrice,_this.oldPrice,_this.formattedOldPrice,_this.discount,_this.formattedDiscountValue,_this.inStock,_this.stockQuantity,_this.stockAvailability,_this.defaultPictureModel,_this.isSelectionComplete,const DeepCollectionEquality().hash(_this.missingAttributeIds));
}

@override
String toString() {
  final _this = this as ProductOffer;
  return 'ProductOffer(sku: ${_this.sku}, price: ${_this.price}, formattedPrice: ${_this.formattedPrice}, oldPrice: ${_this.oldPrice}, formattedOldPrice: ${_this.formattedOldPrice}, discount: ${_this.discount}, formattedDiscountValue: ${_this.formattedDiscountValue}, inStock: ${_this.inStock}, stockQuantity: ${_this.stockQuantity}, stockAvailability: ${_this.stockAvailability}, defaultPictureModel: ${_this.defaultPictureModel}, isSelectionComplete: ${_this.isSelectionComplete}, missingAttributeIds: ${_this.missingAttributeIds})';
}


}

/// @nodoc
abstract mixin class $ProductOfferCopyWith<$Res>  {
  factory $ProductOfferCopyWith(ProductOffer value, $Res Function(ProductOffer) _then) = _$ProductOfferCopyWithImpl;
@useResult
$Res call({
 String? sku, num? price, String? formattedPrice, num? oldPrice, String? formattedOldPrice, num? discount, String? formattedDiscountValue, bool inStock, int? stockQuantity, String? stockAvailability, Picture? defaultPictureModel, bool isSelectionComplete, List<int> missingAttributeIds
});


$PictureCopyWith<$Res>? get defaultPictureModel;

}
/// @nodoc
class _$ProductOfferCopyWithImpl<$Res>
    implements $ProductOfferCopyWith<$Res> {
  _$ProductOfferCopyWithImpl(this._self, this._then);

  final ProductOffer _self;
  final $Res Function(ProductOffer) _then;

/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sku = freezed,Object? price = freezed,Object? formattedPrice = freezed,Object? oldPrice = freezed,Object? formattedOldPrice = freezed,Object? discount = freezed,Object? formattedDiscountValue = freezed,Object? inStock = null,Object? stockQuantity = freezed,Object? stockAvailability = freezed,Object? defaultPictureModel = freezed,Object? isSelectionComplete = null,Object? missingAttributeIds = null,}) {
  return _then(ProductOffer(
sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,formattedPrice: freezed == formattedPrice ? _self.formattedPrice : formattedPrice // ignore: cast_nullable_to_non_nullable
as String?,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,formattedOldPrice: freezed == formattedOldPrice ? _self.formattedOldPrice : formattedOldPrice // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscountValue: freezed == formattedDiscountValue ? _self.formattedDiscountValue : formattedDiscountValue // ignore: cast_nullable_to_non_nullable
as String?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,stockQuantity: freezed == stockQuantity ? _self.stockQuantity : stockQuantity // ignore: cast_nullable_to_non_nullable
as int?,stockAvailability: freezed == stockAvailability ? _self.stockAvailability : stockAvailability // ignore: cast_nullable_to_non_nullable
as String?,defaultPictureModel: freezed == defaultPictureModel ? _self.defaultPictureModel : defaultPictureModel // ignore: cast_nullable_to_non_nullable
as Picture?,isSelectionComplete: null == isSelectionComplete ? _self.isSelectionComplete : isSelectionComplete // ignore: cast_nullable_to_non_nullable
as bool,missingAttributeIds: null == missingAttributeIds ? _self.missingAttributeIds : missingAttributeIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}
/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PictureCopyWith<$Res>? get defaultPictureModel {
    if (_self.defaultPictureModel == null) {
    return null;
  }

  return $PictureCopyWith<$Res>(_self.defaultPictureModel!, (value) {
    return _then(_self.copyWith(defaultPictureModel: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductOffer].
extension ProductOfferPatterns on ProductOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductOffer value)  $default,){
final _that = this;
switch (_that) {
case _ProductOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductOffer value)?  $default,){
final _that = this;
switch (_that) {
case _ProductOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? sku,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  String? formattedDiscountValue,  bool inStock,  int? stockQuantity,  String? stockAvailability,  Picture? defaultPictureModel,  bool isSelectionComplete,  List<int> missingAttributeIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductOffer() when $default != null:
return $default(_that.sku,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.formattedDiscountValue,_that.inStock,_that.stockQuantity,_that.stockAvailability,_that.defaultPictureModel,_that.isSelectionComplete,_that.missingAttributeIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? sku,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  String? formattedDiscountValue,  bool inStock,  int? stockQuantity,  String? stockAvailability,  Picture? defaultPictureModel,  bool isSelectionComplete,  List<int> missingAttributeIds)  $default,) {final _that = this;
switch (_that) {
case _ProductOffer():
return $default(_that.sku,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.formattedDiscountValue,_that.inStock,_that.stockQuantity,_that.stockAvailability,_that.defaultPictureModel,_that.isSelectionComplete,_that.missingAttributeIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? sku,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  String? formattedDiscountValue,  bool inStock,  int? stockQuantity,  String? stockAvailability,  Picture? defaultPictureModel,  bool isSelectionComplete,  List<int> missingAttributeIds)?  $default,) {final _that = this;
switch (_that) {
case _ProductOffer() when $default != null:
return $default(_that.sku,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.formattedDiscountValue,_that.inStock,_that.stockQuantity,_that.stockAvailability,_that.defaultPictureModel,_that.isSelectionComplete,_that.missingAttributeIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductOffer extends ProductOffer {
  const _ProductOffer({this.sku, this.price, this.formattedPrice, this.oldPrice, this.formattedOldPrice, this.discount, this.formattedDiscountValue, this.inStock = true, this.stockQuantity, this.stockAvailability, this.defaultPictureModel, this.isSelectionComplete = true,  List<int> missingAttributeIds = const <int>[]}): _missingAttributeIds = missingAttributeIds,super._();
  factory _ProductOffer.fromJson(Map<String, dynamic> json) => _$ProductOfferFromJson(json);

@override final  String? sku;
@override final  num? price;
@override final  String? formattedPrice;
@override final  num? oldPrice;
@override final  String? formattedOldPrice;
@override final  num? discount;
@override final  String? formattedDiscountValue;
@override@JsonKey() final  bool inStock;
@override final  int? stockQuantity;
@override final  String? stockAvailability;
@override final  Picture? defaultPictureModel;
@override@JsonKey() final  bool isSelectionComplete;
 final  List<int> _missingAttributeIds;
@override@JsonKey() List<int> get missingAttributeIds {
  if (_missingAttributeIds is EqualUnmodifiableListView) return _missingAttributeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missingAttributeIds);
}


/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductOfferCopyWith<_ProductOffer> get copyWith => __$ProductOfferCopyWithImpl<_ProductOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductOfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductOffer&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.price, price) || other.price == price)&&(identical(other.formattedPrice, formattedPrice) || other.formattedPrice == formattedPrice)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.formattedOldPrice, formattedOldPrice) || other.formattedOldPrice == formattedOldPrice)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.formattedDiscountValue, formattedDiscountValue) || other.formattedDiscountValue == formattedDiscountValue)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.stockQuantity, stockQuantity) || other.stockQuantity == stockQuantity)&&(identical(other.stockAvailability, stockAvailability) || other.stockAvailability == stockAvailability)&&(identical(other.defaultPictureModel, defaultPictureModel) || other.defaultPictureModel == defaultPictureModel)&&(identical(other.isSelectionComplete, isSelectionComplete) || other.isSelectionComplete == isSelectionComplete)&&const DeepCollectionEquality().equals(other.missingAttributeIds, _missingAttributeIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sku,price,formattedPrice,oldPrice,formattedOldPrice,discount,formattedDiscountValue,inStock,stockQuantity,stockAvailability,defaultPictureModel,isSelectionComplete,const DeepCollectionEquality().hash(_missingAttributeIds));
}

@override
String toString() {
    return 'ProductOffer(sku: $sku, price: $price, formattedPrice: $formattedPrice, oldPrice: $oldPrice, formattedOldPrice: $formattedOldPrice, discount: $discount, formattedDiscountValue: $formattedDiscountValue, inStock: $inStock, stockQuantity: $stockQuantity, stockAvailability: $stockAvailability, defaultPictureModel: $defaultPictureModel, isSelectionComplete: $isSelectionComplete, missingAttributeIds: $missingAttributeIds)';
}


}

/// @nodoc
abstract mixin class _$ProductOfferCopyWith<$Res> implements $ProductOfferCopyWith<$Res> {
  factory _$ProductOfferCopyWith(_ProductOffer value, $Res Function(_ProductOffer) _then) = __$ProductOfferCopyWithImpl;
@override @useResult
$Res call({
 String? sku, num? price, String? formattedPrice, num? oldPrice, String? formattedOldPrice, num? discount, String? formattedDiscountValue, bool inStock, int? stockQuantity, String? stockAvailability, Picture? defaultPictureModel, bool isSelectionComplete, List<int> missingAttributeIds
});


@override $PictureCopyWith<$Res>? get defaultPictureModel;

}
/// @nodoc
class __$ProductOfferCopyWithImpl<$Res>
    implements _$ProductOfferCopyWith<$Res> {
  __$ProductOfferCopyWithImpl(this._self, this._then);

  final _ProductOffer _self;
  final $Res Function(_ProductOffer) _then;

/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sku = freezed,Object? price = freezed,Object? formattedPrice = freezed,Object? oldPrice = freezed,Object? formattedOldPrice = freezed,Object? discount = freezed,Object? formattedDiscountValue = freezed,Object? inStock = null,Object? stockQuantity = freezed,Object? stockAvailability = freezed,Object? defaultPictureModel = freezed,Object? isSelectionComplete = null,Object? missingAttributeIds = null,}) {
  return _then(_ProductOffer(
sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,formattedPrice: freezed == formattedPrice ? _self.formattedPrice : formattedPrice // ignore: cast_nullable_to_non_nullable
as String?,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,formattedOldPrice: freezed == formattedOldPrice ? _self.formattedOldPrice : formattedOldPrice // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,formattedDiscountValue: freezed == formattedDiscountValue ? _self.formattedDiscountValue : formattedDiscountValue // ignore: cast_nullable_to_non_nullable
as String?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,stockQuantity: freezed == stockQuantity ? _self.stockQuantity : stockQuantity // ignore: cast_nullable_to_non_nullable
as int?,stockAvailability: freezed == stockAvailability ? _self.stockAvailability : stockAvailability // ignore: cast_nullable_to_non_nullable
as String?,defaultPictureModel: freezed == defaultPictureModel ? _self.defaultPictureModel : defaultPictureModel // ignore: cast_nullable_to_non_nullable
as Picture?,isSelectionComplete: null == isSelectionComplete ? _self.isSelectionComplete : isSelectionComplete // ignore: cast_nullable_to_non_nullable
as bool,missingAttributeIds: null == missingAttributeIds ? _self._missingAttributeIds : missingAttributeIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

/// Create a copy of ProductOffer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PictureCopyWith<$Res>? get defaultPictureModel {
    if (_self.defaultPictureModel == null) {
    return null;
  }

  return $PictureCopyWith<$Res>(_self.defaultPictureModel!, (value) {
    return _then(_self.copyWith(defaultPictureModel: value));
  });
}
}


/// @nodoc
mixin _$ProductDetails {

 int get id; String get name; String? get shortDescription; String? get fullDescription; List<Picture> get pictureModels; bool get isFreeShipping; String? get deliveryDate; String? get returnPolicy; List<Manufacturer> get manufacturers; List<Specification> get specifications; List<ProductTag> get productTags; List<ProductAttribute> get attributes; int get orderMinimumQuantity; int? get orderMaximumQuantity; bool get isInWishlist; bool get wishlistEnabled; bool get shoppingCartEnabled; bool get disableBuyButton;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetails&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.fullDescription, _this.fullDescription) || other.fullDescription == _this.fullDescription)&&const DeepCollectionEquality().equals(other.pictureModels, _this.pictureModels)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.deliveryDate, _this.deliveryDate) || other.deliveryDate == _this.deliveryDate)&&(identical(other.returnPolicy, _this.returnPolicy) || other.returnPolicy == _this.returnPolicy)&&const DeepCollectionEquality().equals(other.manufacturers, _this.manufacturers)&&const DeepCollectionEquality().equals(other.specifications, _this.specifications)&&const DeepCollectionEquality().equals(other.productTags, _this.productTags)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes)&&(identical(other.orderMinimumQuantity, _this.orderMinimumQuantity) || other.orderMinimumQuantity == _this.orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, _this.orderMaximumQuantity) || other.orderMaximumQuantity == _this.orderMaximumQuantity)&&(identical(other.isInWishlist, _this.isInWishlist) || other.isInWishlist == _this.isInWishlist)&&(identical(other.wishlistEnabled, _this.wishlistEnabled) || other.wishlistEnabled == _this.wishlistEnabled)&&(identical(other.shoppingCartEnabled, _this.shoppingCartEnabled) || other.shoppingCartEnabled == _this.shoppingCartEnabled)&&(identical(other.disableBuyButton, _this.disableBuyButton) || other.disableBuyButton == _this.disableBuyButton));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetails;
  return Object.hash(runtimeType,_this.id,_this.name,_this.shortDescription,_this.fullDescription,const DeepCollectionEquality().hash(_this.pictureModels),_this.isFreeShipping,_this.deliveryDate,_this.returnPolicy,const DeepCollectionEquality().hash(_this.manufacturers),const DeepCollectionEquality().hash(_this.specifications),const DeepCollectionEquality().hash(_this.productTags),const DeepCollectionEquality().hash(_this.attributes),_this.orderMinimumQuantity,_this.orderMaximumQuantity,_this.isInWishlist,_this.wishlistEnabled,_this.shoppingCartEnabled,_this.disableBuyButton);
}

@override
String toString() {
  final _this = this as ProductDetails;
  return 'ProductDetails(id: ${_this.id}, name: ${_this.name}, shortDescription: ${_this.shortDescription}, fullDescription: ${_this.fullDescription}, pictureModels: ${_this.pictureModels}, isFreeShipping: ${_this.isFreeShipping}, deliveryDate: ${_this.deliveryDate}, returnPolicy: ${_this.returnPolicy}, manufacturers: ${_this.manufacturers}, specifications: ${_this.specifications}, productTags: ${_this.productTags}, attributes: ${_this.attributes}, orderMinimumQuantity: ${_this.orderMinimumQuantity}, orderMaximumQuantity: ${_this.orderMaximumQuantity}, isInWishlist: ${_this.isInWishlist}, wishlistEnabled: ${_this.wishlistEnabled}, shoppingCartEnabled: ${_this.shoppingCartEnabled}, disableBuyButton: ${_this.disableBuyButton})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsCopyWith<$Res>  {
  factory $ProductDetailsCopyWith(ProductDetails value, $Res Function(ProductDetails) _then) = _$ProductDetailsCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? shortDescription, String? fullDescription, List<Picture> pictureModels, bool isFreeShipping, String? deliveryDate, String? returnPolicy, List<Manufacturer> manufacturers, List<Specification> specifications, List<ProductTag> productTags, List<ProductAttribute> attributes, int orderMinimumQuantity, int? orderMaximumQuantity, bool isInWishlist, bool wishlistEnabled, bool shoppingCartEnabled, bool disableBuyButton
});




}
/// @nodoc
class _$ProductDetailsCopyWithImpl<$Res>
    implements $ProductDetailsCopyWith<$Res> {
  _$ProductDetailsCopyWithImpl(this._self, this._then);

  final ProductDetails _self;
  final $Res Function(ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortDescription = freezed,Object? fullDescription = freezed,Object? pictureModels = null,Object? isFreeShipping = null,Object? deliveryDate = freezed,Object? returnPolicy = freezed,Object? manufacturers = null,Object? specifications = null,Object? productTags = null,Object? attributes = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? isInWishlist = null,Object? wishlistEnabled = null,Object? shoppingCartEnabled = null,Object? disableBuyButton = null,}) {
  return _then(ProductDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,fullDescription: freezed == fullDescription ? _self.fullDescription : fullDescription // ignore: cast_nullable_to_non_nullable
as String?,pictureModels: null == pictureModels ? _self.pictureModels : pictureModels // ignore: cast_nullable_to_non_nullable
as List<Picture>,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,deliveryDate: freezed == deliveryDate ? _self.deliveryDate : deliveryDate // ignore: cast_nullable_to_non_nullable
as String?,returnPolicy: freezed == returnPolicy ? _self.returnPolicy : returnPolicy // ignore: cast_nullable_to_non_nullable
as String?,manufacturers: null == manufacturers ? _self.manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<Manufacturer>,specifications: null == specifications ? _self.specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<Specification>,productTags: null == productTags ? _self.productTags : productTags // ignore: cast_nullable_to_non_nullable
as List<ProductTag>,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttribute>,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,isInWishlist: null == isInWishlist ? _self.isInWishlist : isInWishlist // ignore: cast_nullable_to_non_nullable
as bool,wishlistEnabled: null == wishlistEnabled ? _self.wishlistEnabled : wishlistEnabled // ignore: cast_nullable_to_non_nullable
as bool,shoppingCartEnabled: null == shoppingCartEnabled ? _self.shoppingCartEnabled : shoppingCartEnabled // ignore: cast_nullable_to_non_nullable
as bool,disableBuyButton: null == disableBuyButton ? _self.disableBuyButton : disableBuyButton // ignore: cast_nullable_to_non_nullable
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? shortDescription,  String? fullDescription,  List<Picture> pictureModels,  bool isFreeShipping,  String? deliveryDate,  String? returnPolicy,  List<Manufacturer> manufacturers,  List<Specification> specifications,  List<ProductTag> productTags,  List<ProductAttribute> attributes,  int orderMinimumQuantity,  int? orderMaximumQuantity,  bool isInWishlist,  bool wishlistEnabled,  bool shoppingCartEnabled,  bool disableBuyButton)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.fullDescription,_that.pictureModels,_that.isFreeShipping,_that.deliveryDate,_that.returnPolicy,_that.manufacturers,_that.specifications,_that.productTags,_that.attributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.isInWishlist,_that.wishlistEnabled,_that.shoppingCartEnabled,_that.disableBuyButton);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? shortDescription,  String? fullDescription,  List<Picture> pictureModels,  bool isFreeShipping,  String? deliveryDate,  String? returnPolicy,  List<Manufacturer> manufacturers,  List<Specification> specifications,  List<ProductTag> productTags,  List<ProductAttribute> attributes,  int orderMinimumQuantity,  int? orderMaximumQuantity,  bool isInWishlist,  bool wishlistEnabled,  bool shoppingCartEnabled,  bool disableBuyButton)  $default,) {final _that = this;
switch (_that) {
case _ProductDetails():
return $default(_that.id,_that.name,_that.shortDescription,_that.fullDescription,_that.pictureModels,_that.isFreeShipping,_that.deliveryDate,_that.returnPolicy,_that.manufacturers,_that.specifications,_that.productTags,_that.attributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.isInWishlist,_that.wishlistEnabled,_that.shoppingCartEnabled,_that.disableBuyButton);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? shortDescription,  String? fullDescription,  List<Picture> pictureModels,  bool isFreeShipping,  String? deliveryDate,  String? returnPolicy,  List<Manufacturer> manufacturers,  List<Specification> specifications,  List<ProductTag> productTags,  List<ProductAttribute> attributes,  int orderMinimumQuantity,  int? orderMaximumQuantity,  bool isInWishlist,  bool wishlistEnabled,  bool shoppingCartEnabled,  bool disableBuyButton)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.fullDescription,_that.pictureModels,_that.isFreeShipping,_that.deliveryDate,_that.returnPolicy,_that.manufacturers,_that.specifications,_that.productTags,_that.attributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity,_that.isInWishlist,_that.wishlistEnabled,_that.shoppingCartEnabled,_that.disableBuyButton);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetails implements ProductDetails {
  const _ProductDetails({required this.id, required this.name, this.shortDescription, this.fullDescription,  List<Picture> pictureModels = const <Picture>[], this.isFreeShipping = false, this.deliveryDate, this.returnPolicy,  List<Manufacturer> manufacturers = const <Manufacturer>[],  List<Specification> specifications = const <Specification>[],  List<ProductTag> productTags = const <ProductTag>[],  List<ProductAttribute> attributes = const <ProductAttribute>[], this.orderMinimumQuantity = 1, this.orderMaximumQuantity, this.isInWishlist = false, this.wishlistEnabled = true, this.shoppingCartEnabled = true, this.disableBuyButton = false}): _pictureModels = pictureModels,_manufacturers = manufacturers,_specifications = specifications,_productTags = productTags,_attributes = attributes;
  factory _ProductDetails.fromJson(Map<String, dynamic> json) => _$ProductDetailsFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? shortDescription;
@override final  String? fullDescription;
 final  List<Picture> _pictureModels;
@override@JsonKey() List<Picture> get pictureModels {
  if (_pictureModels is EqualUnmodifiableListView) return _pictureModels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pictureModels);
}

@override@JsonKey() final  bool isFreeShipping;
@override final  String? deliveryDate;
@override final  String? returnPolicy;
 final  List<Manufacturer> _manufacturers;
@override@JsonKey() List<Manufacturer> get manufacturers {
  if (_manufacturers is EqualUnmodifiableListView) return _manufacturers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_manufacturers);
}

 final  List<Specification> _specifications;
@override@JsonKey() List<Specification> get specifications {
  if (_specifications is EqualUnmodifiableListView) return _specifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specifications);
}

 final  List<ProductTag> _productTags;
@override@JsonKey() List<ProductTag> get productTags {
  if (_productTags is EqualUnmodifiableListView) return _productTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_productTags);
}

 final  List<ProductAttribute> _attributes;
@override@JsonKey() List<ProductAttribute> get attributes {
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributes);
}

@override@JsonKey() final  int orderMinimumQuantity;
@override final  int? orderMaximumQuantity;
@override@JsonKey() final  bool isInWishlist;
@override@JsonKey() final  bool wishlistEnabled;
@override@JsonKey() final  bool shoppingCartEnabled;
@override@JsonKey() final  bool disableBuyButton;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.fullDescription, fullDescription) || other.fullDescription == fullDescription)&&const DeepCollectionEquality().equals(other.pictureModels, _pictureModels)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.deliveryDate, deliveryDate) || other.deliveryDate == deliveryDate)&&(identical(other.returnPolicy, returnPolicy) || other.returnPolicy == returnPolicy)&&const DeepCollectionEquality().equals(other.manufacturers, _manufacturers)&&const DeepCollectionEquality().equals(other.specifications, _specifications)&&const DeepCollectionEquality().equals(other.productTags, _productTags)&&const DeepCollectionEquality().equals(other.attributes, _attributes)&&(identical(other.orderMinimumQuantity, orderMinimumQuantity) || other.orderMinimumQuantity == orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, orderMaximumQuantity) || other.orderMaximumQuantity == orderMaximumQuantity)&&(identical(other.isInWishlist, isInWishlist) || other.isInWishlist == isInWishlist)&&(identical(other.wishlistEnabled, wishlistEnabled) || other.wishlistEnabled == wishlistEnabled)&&(identical(other.shoppingCartEnabled, shoppingCartEnabled) || other.shoppingCartEnabled == shoppingCartEnabled)&&(identical(other.disableBuyButton, disableBuyButton) || other.disableBuyButton == disableBuyButton));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,shortDescription,fullDescription,const DeepCollectionEquality().hash(_pictureModels),isFreeShipping,deliveryDate,returnPolicy,const DeepCollectionEquality().hash(_manufacturers),const DeepCollectionEquality().hash(_specifications),const DeepCollectionEquality().hash(_productTags),const DeepCollectionEquality().hash(_attributes),orderMinimumQuantity,orderMaximumQuantity,isInWishlist,wishlistEnabled,shoppingCartEnabled,disableBuyButton);
}

@override
String toString() {
    return 'ProductDetails(id: $id, name: $name, shortDescription: $shortDescription, fullDescription: $fullDescription, pictureModels: $pictureModels, isFreeShipping: $isFreeShipping, deliveryDate: $deliveryDate, returnPolicy: $returnPolicy, manufacturers: $manufacturers, specifications: $specifications, productTags: $productTags, attributes: $attributes, orderMinimumQuantity: $orderMinimumQuantity, orderMaximumQuantity: $orderMaximumQuantity, isInWishlist: $isInWishlist, wishlistEnabled: $wishlistEnabled, shoppingCartEnabled: $shoppingCartEnabled, disableBuyButton: $disableBuyButton)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsCopyWith<$Res> implements $ProductDetailsCopyWith<$Res> {
  factory _$ProductDetailsCopyWith(_ProductDetails value, $Res Function(_ProductDetails) _then) = __$ProductDetailsCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? shortDescription, String? fullDescription, List<Picture> pictureModels, bool isFreeShipping, String? deliveryDate, String? returnPolicy, List<Manufacturer> manufacturers, List<Specification> specifications, List<ProductTag> productTags, List<ProductAttribute> attributes, int orderMinimumQuantity, int? orderMaximumQuantity, bool isInWishlist, bool wishlistEnabled, bool shoppingCartEnabled, bool disableBuyButton
});




}
/// @nodoc
class __$ProductDetailsCopyWithImpl<$Res>
    implements _$ProductDetailsCopyWith<$Res> {
  __$ProductDetailsCopyWithImpl(this._self, this._then);

  final _ProductDetails _self;
  final $Res Function(_ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortDescription = freezed,Object? fullDescription = freezed,Object? pictureModels = null,Object? isFreeShipping = null,Object? deliveryDate = freezed,Object? returnPolicy = freezed,Object? manufacturers = null,Object? specifications = null,Object? productTags = null,Object? attributes = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,Object? isInWishlist = null,Object? wishlistEnabled = null,Object? shoppingCartEnabled = null,Object? disableBuyButton = null,}) {
  return _then(_ProductDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,fullDescription: freezed == fullDescription ? _self.fullDescription : fullDescription // ignore: cast_nullable_to_non_nullable
as String?,pictureModels: null == pictureModels ? _self._pictureModels : pictureModels // ignore: cast_nullable_to_non_nullable
as List<Picture>,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,deliveryDate: freezed == deliveryDate ? _self.deliveryDate : deliveryDate // ignore: cast_nullable_to_non_nullable
as String?,returnPolicy: freezed == returnPolicy ? _self.returnPolicy : returnPolicy // ignore: cast_nullable_to_non_nullable
as String?,manufacturers: null == manufacturers ? _self._manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<Manufacturer>,specifications: null == specifications ? _self._specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<Specification>,productTags: null == productTags ? _self._productTags : productTags // ignore: cast_nullable_to_non_nullable
as List<ProductTag>,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttribute>,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,isInWishlist: null == isInWishlist ? _self.isInWishlist : isInWishlist // ignore: cast_nullable_to_non_nullable
as bool,wishlistEnabled: null == wishlistEnabled ? _self.wishlistEnabled : wishlistEnabled // ignore: cast_nullable_to_non_nullable
as bool,shoppingCartEnabled: null == shoppingCartEnabled ? _self.shoppingCartEnabled : shoppingCartEnabled // ignore: cast_nullable_to_non_nullable
as bool,disableBuyButton: null == disableBuyButton ? _self.disableBuyButton : disableBuyButton // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProductAttribute {

 int get id; String get name; String? get controlType; bool get isRequired; List<AttributeValue> get values;
/// Create a copy of ProductAttribute
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAttributeCopyWith<ProductAttribute> get copyWith => _$ProductAttributeCopyWithImpl<ProductAttribute>(this as ProductAttribute, _$identity);

  /// Serializes this ProductAttribute to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductAttribute;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAttribute&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.controlType, _this.controlType) || other.controlType == _this.controlType)&&(identical(other.isRequired, _this.isRequired) || other.isRequired == _this.isRequired)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductAttribute;
  return Object.hash(runtimeType,_this.id,_this.name,_this.controlType,_this.isRequired,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as ProductAttribute;
  return 'ProductAttribute(id: ${_this.id}, name: ${_this.name}, controlType: ${_this.controlType}, isRequired: ${_this.isRequired}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $ProductAttributeCopyWith<$Res>  {
  factory $ProductAttributeCopyWith(ProductAttribute value, $Res Function(ProductAttribute) _then) = _$ProductAttributeCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? controlType, bool isRequired, List<AttributeValue> values
});




}
/// @nodoc
class _$ProductAttributeCopyWithImpl<$Res>
    implements $ProductAttributeCopyWith<$Res> {
  _$ProductAttributeCopyWithImpl(this._self, this._then);

  final ProductAttribute _self;
  final $Res Function(ProductAttribute) _then;

/// Create a copy of ProductAttribute
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? controlType = freezed,Object? isRequired = null,Object? values = null,}) {
  return _then(ProductAttribute(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,controlType: freezed == controlType ? _self.controlType : controlType // ignore: cast_nullable_to_non_nullable
as String?,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<AttributeValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductAttribute].
extension ProductAttributePatterns on ProductAttribute {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductAttribute value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductAttribute() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductAttribute value)  $default,){
final _that = this;
switch (_that) {
case _ProductAttribute():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductAttribute value)?  $default,){
final _that = this;
switch (_that) {
case _ProductAttribute() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? controlType,  bool isRequired,  List<AttributeValue> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductAttribute() when $default != null:
return $default(_that.id,_that.name,_that.controlType,_that.isRequired,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? controlType,  bool isRequired,  List<AttributeValue> values)  $default,) {final _that = this;
switch (_that) {
case _ProductAttribute():
return $default(_that.id,_that.name,_that.controlType,_that.isRequired,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? controlType,  bool isRequired,  List<AttributeValue> values)?  $default,) {final _that = this;
switch (_that) {
case _ProductAttribute() when $default != null:
return $default(_that.id,_that.name,_that.controlType,_that.isRequired,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductAttribute extends ProductAttribute {
  const _ProductAttribute({required this.id, required this.name, this.controlType, this.isRequired = false,  List<AttributeValue> values = const <AttributeValue>[]}): _values = values,super._();
  factory _ProductAttribute.fromJson(Map<String, dynamic> json) => _$ProductAttributeFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? controlType;
@override@JsonKey() final  bool isRequired;
 final  List<AttributeValue> _values;
@override@JsonKey() List<AttributeValue> get values {
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_values);
}


/// Create a copy of ProductAttribute
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAttributeCopyWith<_ProductAttribute> get copyWith => __$ProductAttributeCopyWithImpl<_ProductAttribute>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductAttributeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAttribute&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.controlType, controlType) || other.controlType == controlType)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,controlType,isRequired,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'ProductAttribute(id: $id, name: $name, controlType: $controlType, isRequired: $isRequired, values: $values)';
}


}

/// @nodoc
abstract mixin class _$ProductAttributeCopyWith<$Res> implements $ProductAttributeCopyWith<$Res> {
  factory _$ProductAttributeCopyWith(_ProductAttribute value, $Res Function(_ProductAttribute) _then) = __$ProductAttributeCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? controlType, bool isRequired, List<AttributeValue> values
});




}
/// @nodoc
class __$ProductAttributeCopyWithImpl<$Res>
    implements _$ProductAttributeCopyWith<$Res> {
  __$ProductAttributeCopyWithImpl(this._self, this._then);

  final _ProductAttribute _self;
  final $Res Function(_ProductAttribute) _then;

/// Create a copy of ProductAttribute
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? controlType = freezed,Object? isRequired = null,Object? values = null,}) {
  return _then(_ProductAttribute(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,controlType: freezed == controlType ? _self.controlType : controlType // ignore: cast_nullable_to_non_nullable
as String?,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<AttributeValue>,
  ));
}


}


/// @nodoc
mixin _$AttributeValue {

 int get id; String get name; String? get colorRgb; String? get formattedPriceAdjustment; bool get isPreSelected;
/// Create a copy of AttributeValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttributeValueCopyWith<AttributeValue> get copyWith => _$AttributeValueCopyWithImpl<AttributeValue>(this as AttributeValue, _$identity);

  /// Serializes this AttributeValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttributeValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttributeValue&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorRgb, _this.colorRgb) || other.colorRgb == _this.colorRgb)&&(identical(other.formattedPriceAdjustment, _this.formattedPriceAdjustment) || other.formattedPriceAdjustment == _this.formattedPriceAdjustment)&&(identical(other.isPreSelected, _this.isPreSelected) || other.isPreSelected == _this.isPreSelected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttributeValue;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorRgb,_this.formattedPriceAdjustment,_this.isPreSelected);
}

@override
String toString() {
  final _this = this as AttributeValue;
  return 'AttributeValue(id: ${_this.id}, name: ${_this.name}, colorRgb: ${_this.colorRgb}, formattedPriceAdjustment: ${_this.formattedPriceAdjustment}, isPreSelected: ${_this.isPreSelected})';
}


}

/// @nodoc
abstract mixin class $AttributeValueCopyWith<$Res>  {
  factory $AttributeValueCopyWith(AttributeValue value, $Res Function(AttributeValue) _then) = _$AttributeValueCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? colorRgb, String? formattedPriceAdjustment, bool isPreSelected
});




}
/// @nodoc
class _$AttributeValueCopyWithImpl<$Res>
    implements $AttributeValueCopyWith<$Res> {
  _$AttributeValueCopyWithImpl(this._self, this._then);

  final AttributeValue _self;
  final $Res Function(AttributeValue) _then;

/// Create a copy of AttributeValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? colorRgb = freezed,Object? formattedPriceAdjustment = freezed,Object? isPreSelected = null,}) {
  return _then(AttributeValue(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorRgb: freezed == colorRgb ? _self.colorRgb : colorRgb // ignore: cast_nullable_to_non_nullable
as String?,formattedPriceAdjustment: freezed == formattedPriceAdjustment ? _self.formattedPriceAdjustment : formattedPriceAdjustment // ignore: cast_nullable_to_non_nullable
as String?,isPreSelected: null == isPreSelected ? _self.isPreSelected : isPreSelected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AttributeValue].
extension AttributeValuePatterns on AttributeValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttributeValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttributeValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttributeValue value)  $default,){
final _that = this;
switch (_that) {
case _AttributeValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttributeValue value)?  $default,){
final _that = this;
switch (_that) {
case _AttributeValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? colorRgb,  String? formattedPriceAdjustment,  bool isPreSelected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttributeValue() when $default != null:
return $default(_that.id,_that.name,_that.colorRgb,_that.formattedPriceAdjustment,_that.isPreSelected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? colorRgb,  String? formattedPriceAdjustment,  bool isPreSelected)  $default,) {final _that = this;
switch (_that) {
case _AttributeValue():
return $default(_that.id,_that.name,_that.colorRgb,_that.formattedPriceAdjustment,_that.isPreSelected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? colorRgb,  String? formattedPriceAdjustment,  bool isPreSelected)?  $default,) {final _that = this;
switch (_that) {
case _AttributeValue() when $default != null:
return $default(_that.id,_that.name,_that.colorRgb,_that.formattedPriceAdjustment,_that.isPreSelected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttributeValue implements AttributeValue {
  const _AttributeValue({required this.id, required this.name, this.colorRgb, this.formattedPriceAdjustment, this.isPreSelected = false});
  factory _AttributeValue.fromJson(Map<String, dynamic> json) => _$AttributeValueFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? colorRgb;
@override final  String? formattedPriceAdjustment;
@override@JsonKey() final  bool isPreSelected;

/// Create a copy of AttributeValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttributeValueCopyWith<_AttributeValue> get copyWith => __$AttributeValueCopyWithImpl<_AttributeValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttributeValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttributeValue&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorRgb, colorRgb) || other.colorRgb == colorRgb)&&(identical(other.formattedPriceAdjustment, formattedPriceAdjustment) || other.formattedPriceAdjustment == formattedPriceAdjustment)&&(identical(other.isPreSelected, isPreSelected) || other.isPreSelected == isPreSelected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorRgb,formattedPriceAdjustment,isPreSelected);
}

@override
String toString() {
    return 'AttributeValue(id: $id, name: $name, colorRgb: $colorRgb, formattedPriceAdjustment: $formattedPriceAdjustment, isPreSelected: $isPreSelected)';
}


}

/// @nodoc
abstract mixin class _$AttributeValueCopyWith<$Res> implements $AttributeValueCopyWith<$Res> {
  factory _$AttributeValueCopyWith(_AttributeValue value, $Res Function(_AttributeValue) _then) = __$AttributeValueCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? colorRgb, String? formattedPriceAdjustment, bool isPreSelected
});




}
/// @nodoc
class __$AttributeValueCopyWithImpl<$Res>
    implements _$AttributeValueCopyWith<$Res> {
  __$AttributeValueCopyWithImpl(this._self, this._then);

  final _AttributeValue _self;
  final $Res Function(_AttributeValue) _then;

/// Create a copy of AttributeValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? colorRgb = freezed,Object? formattedPriceAdjustment = freezed,Object? isPreSelected = null,}) {
  return _then(_AttributeValue(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorRgb: freezed == colorRgb ? _self.colorRgb : colorRgb // ignore: cast_nullable_to_non_nullable
as String?,formattedPriceAdjustment: freezed == formattedPriceAdjustment ? _self.formattedPriceAdjustment : formattedPriceAdjustment // ignore: cast_nullable_to_non_nullable
as String?,isPreSelected: null == isPreSelected ? _self.isPreSelected : isPreSelected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Specification {

 String get name; String get value;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Specification&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Specification;
  return Object.hash(runtimeType,_this.name,_this.value);
}

@override
String toString() {
  final _this = this as Specification;
  return 'Specification(name: ${_this.name}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $SpecificationCopyWith<$Res>  {
  factory $SpecificationCopyWith(Specification value, $Res Function(Specification) _then) = _$SpecificationCopyWithImpl;
@useResult
$Res call({
 String name, String value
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
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(Specification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Specification() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String value)  $default,) {final _that = this;
switch (_that) {
case _Specification():
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String value)?  $default,) {final _that = this;
switch (_that) {
case _Specification() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Specification implements Specification {
  const _Specification({required this.name, required this.value});
  factory _Specification.fromJson(Map<String, dynamic> json) => _$SpecificationFromJson(json);

@override final  String name;
@override final  String value;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Specification&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,value);
}

@override
String toString() {
    return 'Specification(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$SpecificationCopyWith<$Res> implements $SpecificationCopyWith<$Res> {
  factory _$SpecificationCopyWith(_Specification value, $Res Function(_Specification) _then) = __$SpecificationCopyWithImpl;
@override @useResult
$Res call({
 String name, String value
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
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_Specification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProductTag {

 String get name;
/// Create a copy of ProductTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductTagCopyWith<ProductTag> get copyWith => _$ProductTagCopyWithImpl<ProductTag>(this as ProductTag, _$identity);

  /// Serializes this ProductTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductTag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductTag&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductTag;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as ProductTag;
  return 'ProductTag(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ProductTagCopyWith<$Res>  {
  factory $ProductTagCopyWith(ProductTag value, $Res Function(ProductTag) _then) = _$ProductTagCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$ProductTagCopyWithImpl<$Res>
    implements $ProductTagCopyWith<$Res> {
  _$ProductTagCopyWithImpl(this._self, this._then);

  final ProductTag _self;
  final $Res Function(ProductTag) _then;

/// Create a copy of ProductTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(ProductTag(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductTag].
extension ProductTagPatterns on ProductTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductTag value)  $default,){
final _that = this;
switch (_that) {
case _ProductTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductTag value)?  $default,){
final _that = this;
switch (_that) {
case _ProductTag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductTag() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _ProductTag():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _ProductTag() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductTag implements ProductTag {
  const _ProductTag({required this.name});
  factory _ProductTag.fromJson(Map<String, dynamic> json) => _$ProductTagFromJson(json);

@override final  String name;

/// Create a copy of ProductTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductTagCopyWith<_ProductTag> get copyWith => __$ProductTagCopyWithImpl<_ProductTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductTagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductTag&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ProductTag(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ProductTagCopyWith<$Res> implements $ProductTagCopyWith<$Res> {
  factory _$ProductTagCopyWith(_ProductTag value, $Res Function(_ProductTag) _then) = __$ProductTagCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$ProductTagCopyWithImpl<$Res>
    implements _$ProductTagCopyWith<$Res> {
  __$ProductTagCopyWithImpl(this._self, this._then);

  final _ProductTag _self;
  final $Res Function(_ProductTag) _then;

/// Create a copy of ProductTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_ProductTag(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
