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

 int get id; String get name; String? get shortDescription; Picture? get defaultPictureModel; num? get price; String? get formattedPrice; num? get oldPrice; String? get formattedOldPrice; num? get discount; bool get inStock; bool get markAsNew; bool get isFreeShipping; bool get disableBuyButton; bool get requiresAttributes; int get orderMinimumQuantity; int? get orderMaximumQuantity;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.defaultPictureModel, _this.defaultPictureModel) || other.defaultPictureModel == _this.defaultPictureModel)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.formattedPrice, _this.formattedPrice) || other.formattedPrice == _this.formattedPrice)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.formattedOldPrice, _this.formattedOldPrice) || other.formattedOldPrice == _this.formattedOldPrice)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock)&&(identical(other.markAsNew, _this.markAsNew) || other.markAsNew == _this.markAsNew)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.disableBuyButton, _this.disableBuyButton) || other.disableBuyButton == _this.disableBuyButton)&&(identical(other.requiresAttributes, _this.requiresAttributes) || other.requiresAttributes == _this.requiresAttributes)&&(identical(other.orderMinimumQuantity, _this.orderMinimumQuantity) || other.orderMinimumQuantity == _this.orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, _this.orderMaximumQuantity) || other.orderMaximumQuantity == _this.orderMaximumQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.shortDescription,_this.defaultPictureModel,_this.price,_this.formattedPrice,_this.oldPrice,_this.formattedOldPrice,_this.discount,_this.inStock,_this.markAsNew,_this.isFreeShipping,_this.disableBuyButton,_this.requiresAttributes,_this.orderMinimumQuantity,_this.orderMaximumQuantity);
}

@override
String toString() {
  final _this = this as ProductSummary;
  return 'ProductSummary(id: ${_this.id}, name: ${_this.name}, shortDescription: ${_this.shortDescription}, defaultPictureModel: ${_this.defaultPictureModel}, price: ${_this.price}, formattedPrice: ${_this.formattedPrice}, oldPrice: ${_this.oldPrice}, formattedOldPrice: ${_this.formattedOldPrice}, discount: ${_this.discount}, inStock: ${_this.inStock}, markAsNew: ${_this.markAsNew}, isFreeShipping: ${_this.isFreeShipping}, disableBuyButton: ${_this.disableBuyButton}, requiresAttributes: ${_this.requiresAttributes}, orderMinimumQuantity: ${_this.orderMinimumQuantity}, orderMaximumQuantity: ${_this.orderMaximumQuantity})';
}


}

/// @nodoc
abstract mixin class $ProductSummaryCopyWith<$Res>  {
  factory $ProductSummaryCopyWith(ProductSummary value, $Res Function(ProductSummary) _then) = _$ProductSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? shortDescription, Picture? defaultPictureModel, num? price, String? formattedPrice, num? oldPrice, String? formattedOldPrice, num? discount, bool inStock, bool markAsNew, bool isFreeShipping, bool disableBuyButton, bool requiresAttributes, int orderMinimumQuantity, int? orderMaximumQuantity
});


$PictureCopyWith<$Res>? get defaultPictureModel;

}
/// @nodoc
class _$ProductSummaryCopyWithImpl<$Res>
    implements $ProductSummaryCopyWith<$Res> {
  _$ProductSummaryCopyWithImpl(this._self, this._then);

  final ProductSummary _self;
  final $Res Function(ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortDescription = freezed,Object? defaultPictureModel = freezed,Object? price = freezed,Object? formattedPrice = freezed,Object? oldPrice = freezed,Object? formattedOldPrice = freezed,Object? discount = freezed,Object? inStock = null,Object? markAsNew = null,Object? isFreeShipping = null,Object? disableBuyButton = null,Object? requiresAttributes = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,}) {
  return _then(ProductSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,defaultPictureModel: freezed == defaultPictureModel ? _self.defaultPictureModel : defaultPictureModel // ignore: cast_nullable_to_non_nullable
as Picture?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,formattedPrice: freezed == formattedPrice ? _self.formattedPrice : formattedPrice // ignore: cast_nullable_to_non_nullable
as String?,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,formattedOldPrice: freezed == formattedOldPrice ? _self.formattedOldPrice : formattedOldPrice // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,markAsNew: null == markAsNew ? _self.markAsNew : markAsNew // ignore: cast_nullable_to_non_nullable
as bool,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,disableBuyButton: null == disableBuyButton ? _self.disableBuyButton : disableBuyButton // ignore: cast_nullable_to_non_nullable
as bool,requiresAttributes: null == requiresAttributes ? _self.requiresAttributes : requiresAttributes // ignore: cast_nullable_to_non_nullable
as bool,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ProductSummary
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? shortDescription,  Picture? defaultPictureModel,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  bool inStock,  bool markAsNew,  bool isFreeShipping,  bool disableBuyButton,  bool requiresAttributes,  int orderMinimumQuantity,  int? orderMaximumQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.defaultPictureModel,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.inStock,_that.markAsNew,_that.isFreeShipping,_that.disableBuyButton,_that.requiresAttributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? shortDescription,  Picture? defaultPictureModel,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  bool inStock,  bool markAsNew,  bool isFreeShipping,  bool disableBuyButton,  bool requiresAttributes,  int orderMinimumQuantity,  int? orderMaximumQuantity)  $default,) {final _that = this;
switch (_that) {
case _ProductSummary():
return $default(_that.id,_that.name,_that.shortDescription,_that.defaultPictureModel,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.inStock,_that.markAsNew,_that.isFreeShipping,_that.disableBuyButton,_that.requiresAttributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? shortDescription,  Picture? defaultPictureModel,  num? price,  String? formattedPrice,  num? oldPrice,  String? formattedOldPrice,  num? discount,  bool inStock,  bool markAsNew,  bool isFreeShipping,  bool disableBuyButton,  bool requiresAttributes,  int orderMinimumQuantity,  int? orderMaximumQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.id,_that.name,_that.shortDescription,_that.defaultPictureModel,_that.price,_that.formattedPrice,_that.oldPrice,_that.formattedOldPrice,_that.discount,_that.inStock,_that.markAsNew,_that.isFreeShipping,_that.disableBuyButton,_that.requiresAttributes,_that.orderMinimumQuantity,_that.orderMaximumQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSummary extends ProductSummary {
  const _ProductSummary({required this.id, required this.name, this.shortDescription, this.defaultPictureModel, this.price, this.formattedPrice, this.oldPrice, this.formattedOldPrice, this.discount, this.inStock = true, this.markAsNew = false, this.isFreeShipping = false, this.disableBuyButton = false, this.requiresAttributes = false, this.orderMinimumQuantity = 1, this.orderMaximumQuantity}): super._();
  factory _ProductSummary.fromJson(Map<String, dynamic> json) => _$ProductSummaryFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? shortDescription;
@override final  Picture? defaultPictureModel;
@override final  num? price;
@override final  String? formattedPrice;
@override final  num? oldPrice;
@override final  String? formattedOldPrice;
@override final  num? discount;
@override@JsonKey() final  bool inStock;
@override@JsonKey() final  bool markAsNew;
@override@JsonKey() final  bool isFreeShipping;
@override@JsonKey() final  bool disableBuyButton;
@override@JsonKey() final  bool requiresAttributes;
@override@JsonKey() final  int orderMinimumQuantity;
@override final  int? orderMaximumQuantity;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.defaultPictureModel, defaultPictureModel) || other.defaultPictureModel == defaultPictureModel)&&(identical(other.price, price) || other.price == price)&&(identical(other.formattedPrice, formattedPrice) || other.formattedPrice == formattedPrice)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.formattedOldPrice, formattedOldPrice) || other.formattedOldPrice == formattedOldPrice)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.markAsNew, markAsNew) || other.markAsNew == markAsNew)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.disableBuyButton, disableBuyButton) || other.disableBuyButton == disableBuyButton)&&(identical(other.requiresAttributes, requiresAttributes) || other.requiresAttributes == requiresAttributes)&&(identical(other.orderMinimumQuantity, orderMinimumQuantity) || other.orderMinimumQuantity == orderMinimumQuantity)&&(identical(other.orderMaximumQuantity, orderMaximumQuantity) || other.orderMaximumQuantity == orderMaximumQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,shortDescription,defaultPictureModel,price,formattedPrice,oldPrice,formattedOldPrice,discount,inStock,markAsNew,isFreeShipping,disableBuyButton,requiresAttributes,orderMinimumQuantity,orderMaximumQuantity);
}

@override
String toString() {
    return 'ProductSummary(id: $id, name: $name, shortDescription: $shortDescription, defaultPictureModel: $defaultPictureModel, price: $price, formattedPrice: $formattedPrice, oldPrice: $oldPrice, formattedOldPrice: $formattedOldPrice, discount: $discount, inStock: $inStock, markAsNew: $markAsNew, isFreeShipping: $isFreeShipping, disableBuyButton: $disableBuyButton, requiresAttributes: $requiresAttributes, orderMinimumQuantity: $orderMinimumQuantity, orderMaximumQuantity: $orderMaximumQuantity)';
}


}

/// @nodoc
abstract mixin class _$ProductSummaryCopyWith<$Res> implements $ProductSummaryCopyWith<$Res> {
  factory _$ProductSummaryCopyWith(_ProductSummary value, $Res Function(_ProductSummary) _then) = __$ProductSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? shortDescription, Picture? defaultPictureModel, num? price, String? formattedPrice, num? oldPrice, String? formattedOldPrice, num? discount, bool inStock, bool markAsNew, bool isFreeShipping, bool disableBuyButton, bool requiresAttributes, int orderMinimumQuantity, int? orderMaximumQuantity
});


@override $PictureCopyWith<$Res>? get defaultPictureModel;

}
/// @nodoc
class __$ProductSummaryCopyWithImpl<$Res>
    implements _$ProductSummaryCopyWith<$Res> {
  __$ProductSummaryCopyWithImpl(this._self, this._then);

  final _ProductSummary _self;
  final $Res Function(_ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortDescription = freezed,Object? defaultPictureModel = freezed,Object? price = freezed,Object? formattedPrice = freezed,Object? oldPrice = freezed,Object? formattedOldPrice = freezed,Object? discount = freezed,Object? inStock = null,Object? markAsNew = null,Object? isFreeShipping = null,Object? disableBuyButton = null,Object? requiresAttributes = null,Object? orderMinimumQuantity = null,Object? orderMaximumQuantity = freezed,}) {
  return _then(_ProductSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,defaultPictureModel: freezed == defaultPictureModel ? _self.defaultPictureModel : defaultPictureModel // ignore: cast_nullable_to_non_nullable
as Picture?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,formattedPrice: freezed == formattedPrice ? _self.formattedPrice : formattedPrice // ignore: cast_nullable_to_non_nullable
as String?,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,formattedOldPrice: freezed == formattedOldPrice ? _self.formattedOldPrice : formattedOldPrice // ignore: cast_nullable_to_non_nullable
as String?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as num?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,markAsNew: null == markAsNew ? _self.markAsNew : markAsNew // ignore: cast_nullable_to_non_nullable
as bool,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,disableBuyButton: null == disableBuyButton ? _self.disableBuyButton : disableBuyButton // ignore: cast_nullable_to_non_nullable
as bool,requiresAttributes: null == requiresAttributes ? _self.requiresAttributes : requiresAttributes // ignore: cast_nullable_to_non_nullable
as bool,orderMinimumQuantity: null == orderMinimumQuantity ? _self.orderMinimumQuantity : orderMinimumQuantity // ignore: cast_nullable_to_non_nullable
as int,orderMaximumQuantity: freezed == orderMaximumQuantity ? _self.orderMaximumQuantity : orderMaximumQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ProductSummary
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

// dart format on
