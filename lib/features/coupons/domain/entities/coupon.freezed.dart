// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AvailableCoupon {

 String get couponCode; String get name; String? get description; String get discountType; num get discountValue; num get minimumOrderAmount; num? get maximumDiscountAmount; DateTime? get expiresAt; bool get firstOrderOnly; String get applicabilityScope;
/// Create a copy of AvailableCoupon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailableCouponCopyWith<AvailableCoupon> get copyWith => _$AvailableCouponCopyWithImpl<AvailableCoupon>(this as AvailableCoupon, _$identity);

  /// Serializes this AvailableCoupon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AvailableCoupon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailableCoupon&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.discountType, _this.discountType) || other.discountType == _this.discountType)&&(identical(other.discountValue, _this.discountValue) || other.discountValue == _this.discountValue)&&(identical(other.minimumOrderAmount, _this.minimumOrderAmount) || other.minimumOrderAmount == _this.minimumOrderAmount)&&(identical(other.maximumDiscountAmount, _this.maximumDiscountAmount) || other.maximumDiscountAmount == _this.maximumDiscountAmount)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.firstOrderOnly, _this.firstOrderOnly) || other.firstOrderOnly == _this.firstOrderOnly)&&(identical(other.applicabilityScope, _this.applicabilityScope) || other.applicabilityScope == _this.applicabilityScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AvailableCoupon;
  return Object.hash(runtimeType,_this.couponCode,_this.name,_this.description,_this.discountType,_this.discountValue,_this.minimumOrderAmount,_this.maximumDiscountAmount,_this.expiresAt,_this.firstOrderOnly,_this.applicabilityScope);
}

@override
String toString() {
  final _this = this as AvailableCoupon;
  return 'AvailableCoupon(couponCode: ${_this.couponCode}, name: ${_this.name}, description: ${_this.description}, discountType: ${_this.discountType}, discountValue: ${_this.discountValue}, minimumOrderAmount: ${_this.minimumOrderAmount}, maximumDiscountAmount: ${_this.maximumDiscountAmount}, expiresAt: ${_this.expiresAt}, firstOrderOnly: ${_this.firstOrderOnly}, applicabilityScope: ${_this.applicabilityScope})';
}


}

/// @nodoc
abstract mixin class $AvailableCouponCopyWith<$Res>  {
  factory $AvailableCouponCopyWith(AvailableCoupon value, $Res Function(AvailableCoupon) _then) = _$AvailableCouponCopyWithImpl;
@useResult
$Res call({
 String couponCode, String name, String? description, String discountType, num discountValue, num minimumOrderAmount, num? maximumDiscountAmount, DateTime? expiresAt, bool firstOrderOnly, String applicabilityScope
});




}
/// @nodoc
class _$AvailableCouponCopyWithImpl<$Res>
    implements $AvailableCouponCopyWith<$Res> {
  _$AvailableCouponCopyWithImpl(this._self, this._then);

  final AvailableCoupon _self;
  final $Res Function(AvailableCoupon) _then;

/// Create a copy of AvailableCoupon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? couponCode = null,Object? name = null,Object? description = freezed,Object? discountType = null,Object? discountValue = null,Object? minimumOrderAmount = null,Object? maximumDiscountAmount = freezed,Object? expiresAt = freezed,Object? firstOrderOnly = null,Object? applicabilityScope = null,}) {
  return _then(AvailableCoupon(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,discountType: null == discountType ? _self.discountType : discountType // ignore: cast_nullable_to_non_nullable
as String,discountValue: null == discountValue ? _self.discountValue : discountValue // ignore: cast_nullable_to_non_nullable
as num,minimumOrderAmount: null == minimumOrderAmount ? _self.minimumOrderAmount : minimumOrderAmount // ignore: cast_nullable_to_non_nullable
as num,maximumDiscountAmount: freezed == maximumDiscountAmount ? _self.maximumDiscountAmount : maximumDiscountAmount // ignore: cast_nullable_to_non_nullable
as num?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firstOrderOnly: null == firstOrderOnly ? _self.firstOrderOnly : firstOrderOnly // ignore: cast_nullable_to_non_nullable
as bool,applicabilityScope: null == applicabilityScope ? _self.applicabilityScope : applicabilityScope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AvailableCoupon].
extension AvailableCouponPatterns on AvailableCoupon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvailableCoupon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvailableCoupon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvailableCoupon value)  $default,){
final _that = this;
switch (_that) {
case _AvailableCoupon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvailableCoupon value)?  $default,){
final _that = this;
switch (_that) {
case _AvailableCoupon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String couponCode,  String name,  String? description,  String discountType,  num discountValue,  num minimumOrderAmount,  num? maximumDiscountAmount,  DateTime? expiresAt,  bool firstOrderOnly,  String applicabilityScope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvailableCoupon() when $default != null:
return $default(_that.couponCode,_that.name,_that.description,_that.discountType,_that.discountValue,_that.minimumOrderAmount,_that.maximumDiscountAmount,_that.expiresAt,_that.firstOrderOnly,_that.applicabilityScope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String couponCode,  String name,  String? description,  String discountType,  num discountValue,  num minimumOrderAmount,  num? maximumDiscountAmount,  DateTime? expiresAt,  bool firstOrderOnly,  String applicabilityScope)  $default,) {final _that = this;
switch (_that) {
case _AvailableCoupon():
return $default(_that.couponCode,_that.name,_that.description,_that.discountType,_that.discountValue,_that.minimumOrderAmount,_that.maximumDiscountAmount,_that.expiresAt,_that.firstOrderOnly,_that.applicabilityScope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String couponCode,  String name,  String? description,  String discountType,  num discountValue,  num minimumOrderAmount,  num? maximumDiscountAmount,  DateTime? expiresAt,  bool firstOrderOnly,  String applicabilityScope)?  $default,) {final _that = this;
switch (_that) {
case _AvailableCoupon() when $default != null:
return $default(_that.couponCode,_that.name,_that.description,_that.discountType,_that.discountValue,_that.minimumOrderAmount,_that.maximumDiscountAmount,_that.expiresAt,_that.firstOrderOnly,_that.applicabilityScope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvailableCoupon implements AvailableCoupon {
  const _AvailableCoupon({required this.couponCode, required this.name, this.description, required this.discountType, this.discountValue = 0, this.minimumOrderAmount = 0, this.maximumDiscountAmount, this.expiresAt, this.firstOrderOnly = false, this.applicabilityScope = CouponScope.allProducts});
  factory _AvailableCoupon.fromJson(Map<String, dynamic> json) => _$AvailableCouponFromJson(json);

@override final  String couponCode;
@override final  String name;
@override final  String? description;
@override final  String discountType;
@override@JsonKey() final  num discountValue;
@override@JsonKey() final  num minimumOrderAmount;
@override final  num? maximumDiscountAmount;
@override final  DateTime? expiresAt;
@override@JsonKey() final  bool firstOrderOnly;
@override@JsonKey() final  String applicabilityScope;

/// Create a copy of AvailableCoupon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailableCouponCopyWith<_AvailableCoupon> get copyWith => __$AvailableCouponCopyWithImpl<_AvailableCoupon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvailableCouponToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailableCoupon&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.discountType, discountType) || other.discountType == discountType)&&(identical(other.discountValue, discountValue) || other.discountValue == discountValue)&&(identical(other.minimumOrderAmount, minimumOrderAmount) || other.minimumOrderAmount == minimumOrderAmount)&&(identical(other.maximumDiscountAmount, maximumDiscountAmount) || other.maximumDiscountAmount == maximumDiscountAmount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.firstOrderOnly, firstOrderOnly) || other.firstOrderOnly == firstOrderOnly)&&(identical(other.applicabilityScope, applicabilityScope) || other.applicabilityScope == applicabilityScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,couponCode,name,description,discountType,discountValue,minimumOrderAmount,maximumDiscountAmount,expiresAt,firstOrderOnly,applicabilityScope);
}

@override
String toString() {
    return 'AvailableCoupon(couponCode: $couponCode, name: $name, description: $description, discountType: $discountType, discountValue: $discountValue, minimumOrderAmount: $minimumOrderAmount, maximumDiscountAmount: $maximumDiscountAmount, expiresAt: $expiresAt, firstOrderOnly: $firstOrderOnly, applicabilityScope: $applicabilityScope)';
}


}

/// @nodoc
abstract mixin class _$AvailableCouponCopyWith<$Res> implements $AvailableCouponCopyWith<$Res> {
  factory _$AvailableCouponCopyWith(_AvailableCoupon value, $Res Function(_AvailableCoupon) _then) = __$AvailableCouponCopyWithImpl;
@override @useResult
$Res call({
 String couponCode, String name, String? description, String discountType, num discountValue, num minimumOrderAmount, num? maximumDiscountAmount, DateTime? expiresAt, bool firstOrderOnly, String applicabilityScope
});




}
/// @nodoc
class __$AvailableCouponCopyWithImpl<$Res>
    implements _$AvailableCouponCopyWith<$Res> {
  __$AvailableCouponCopyWithImpl(this._self, this._then);

  final _AvailableCoupon _self;
  final $Res Function(_AvailableCoupon) _then;

/// Create a copy of AvailableCoupon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? couponCode = null,Object? name = null,Object? description = freezed,Object? discountType = null,Object? discountValue = null,Object? minimumOrderAmount = null,Object? maximumDiscountAmount = freezed,Object? expiresAt = freezed,Object? firstOrderOnly = null,Object? applicabilityScope = null,}) {
  return _then(_AvailableCoupon(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,discountType: null == discountType ? _self.discountType : discountType // ignore: cast_nullable_to_non_nullable
as String,discountValue: null == discountValue ? _self.discountValue : discountValue // ignore: cast_nullable_to_non_nullable
as num,minimumOrderAmount: null == minimumOrderAmount ? _self.minimumOrderAmount : minimumOrderAmount // ignore: cast_nullable_to_non_nullable
as num,maximumDiscountAmount: freezed == maximumDiscountAmount ? _self.maximumDiscountAmount : maximumDiscountAmount // ignore: cast_nullable_to_non_nullable
as num?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firstOrderOnly: null == firstOrderOnly ? _self.firstOrderOnly : firstOrderOnly // ignore: cast_nullable_to_non_nullable
as bool,applicabilityScope: null == applicabilityScope ? _self.applicabilityScope : applicabilityScope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CouponError {

 String get code; String get message;
/// Create a copy of CouponError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponErrorCopyWith<CouponError> get copyWith => _$CouponErrorCopyWithImpl<CouponError>(this as CouponError, _$identity);

  /// Serializes this CouponError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CouponError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponError&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CouponError;
  return Object.hash(runtimeType,_this.code,_this.message);
}

@override
String toString() {
  final _this = this as CouponError;
  return 'CouponError(code: ${_this.code}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CouponErrorCopyWith<$Res>  {
  factory $CouponErrorCopyWith(CouponError value, $Res Function(CouponError) _then) = _$CouponErrorCopyWithImpl;
@useResult
$Res call({
 String code, String message
});




}
/// @nodoc
class _$CouponErrorCopyWithImpl<$Res>
    implements $CouponErrorCopyWith<$Res> {
  _$CouponErrorCopyWithImpl(this._self, this._then);

  final CouponError _self;
  final $Res Function(CouponError) _then;

/// Create a copy of CouponError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,}) {
  return _then(CouponError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CouponError].
extension CouponErrorPatterns on CouponError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CouponError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CouponError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CouponError value)  $default,){
final _that = this;
switch (_that) {
case _CouponError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CouponError value)?  $default,){
final _that = this;
switch (_that) {
case _CouponError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CouponError() when $default != null:
return $default(_that.code,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String message)  $default,) {final _that = this;
switch (_that) {
case _CouponError():
return $default(_that.code,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String message)?  $default,) {final _that = this;
switch (_that) {
case _CouponError() when $default != null:
return $default(_that.code,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CouponError implements CouponError {
  const _CouponError({required this.code, required this.message});
  factory _CouponError.fromJson(Map<String, dynamic> json) => _$CouponErrorFromJson(json);

@override final  String code;
@override final  String message;

/// Create a copy of CouponError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CouponErrorCopyWith<_CouponError> get copyWith => __$CouponErrorCopyWithImpl<_CouponError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CouponErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CouponError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message);
}

@override
String toString() {
    return 'CouponError(code: $code, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CouponErrorCopyWith<$Res> implements $CouponErrorCopyWith<$Res> {
  factory _$CouponErrorCopyWith(_CouponError value, $Res Function(_CouponError) _then) = __$CouponErrorCopyWithImpl;
@override @useResult
$Res call({
 String code, String message
});




}
/// @nodoc
class __$CouponErrorCopyWithImpl<$Res>
    implements _$CouponErrorCopyWith<$Res> {
  __$CouponErrorCopyWithImpl(this._self, this._then);

  final _CouponError _self;
  final $Res Function(_CouponError) _then;

/// Create a copy of CouponError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,}) {
  return _then(_CouponError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CouponBreakdown {

 bool get applied; String? get couponCode;/// Set when the applied coupon no longer works for the cart.
 CouponError? get couponError; OrderTotals? get totals;
/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponBreakdownCopyWith<CouponBreakdown> get copyWith => _$CouponBreakdownCopyWithImpl<CouponBreakdown>(this as CouponBreakdown, _$identity);

  /// Serializes this CouponBreakdown to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CouponBreakdown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponBreakdown&&(identical(other.applied, _this.applied) || other.applied == _this.applied)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.couponError, _this.couponError) || other.couponError == _this.couponError)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CouponBreakdown;
  return Object.hash(runtimeType,_this.applied,_this.couponCode,_this.couponError,_this.totals);
}

@override
String toString() {
  final _this = this as CouponBreakdown;
  return 'CouponBreakdown(applied: ${_this.applied}, couponCode: ${_this.couponCode}, couponError: ${_this.couponError}, totals: ${_this.totals})';
}


}

/// @nodoc
abstract mixin class $CouponBreakdownCopyWith<$Res>  {
  factory $CouponBreakdownCopyWith(CouponBreakdown value, $Res Function(CouponBreakdown) _then) = _$CouponBreakdownCopyWithImpl;
@useResult
$Res call({
 bool applied, String? couponCode, CouponError? couponError, OrderTotals? totals
});


$CouponErrorCopyWith<$Res>? get couponError;$OrderTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class _$CouponBreakdownCopyWithImpl<$Res>
    implements $CouponBreakdownCopyWith<$Res> {
  _$CouponBreakdownCopyWithImpl(this._self, this._then);

  final CouponBreakdown _self;
  final $Res Function(CouponBreakdown) _then;

/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applied = null,Object? couponCode = freezed,Object? couponError = freezed,Object? totals = freezed,}) {
  return _then(CouponBreakdown(
applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as bool,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,couponError: freezed == couponError ? _self.couponError : couponError // ignore: cast_nullable_to_non_nullable
as CouponError?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,
  ));
}
/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CouponErrorCopyWith<$Res>? get couponError {
    if (_self.couponError == null) {
    return null;
  }

  return $CouponErrorCopyWith<$Res>(_self.couponError!, (value) {
    return _then(_self.copyWith(couponError: value));
  });
}/// Create a copy of CouponBreakdown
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


/// Adds pattern-matching-related methods to [CouponBreakdown].
extension CouponBreakdownPatterns on CouponBreakdown {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CouponBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CouponBreakdown() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CouponBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _CouponBreakdown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CouponBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _CouponBreakdown() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool applied,  String? couponCode,  CouponError? couponError,  OrderTotals? totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CouponBreakdown() when $default != null:
return $default(_that.applied,_that.couponCode,_that.couponError,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool applied,  String? couponCode,  CouponError? couponError,  OrderTotals? totals)  $default,) {final _that = this;
switch (_that) {
case _CouponBreakdown():
return $default(_that.applied,_that.couponCode,_that.couponError,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool applied,  String? couponCode,  CouponError? couponError,  OrderTotals? totals)?  $default,) {final _that = this;
switch (_that) {
case _CouponBreakdown() when $default != null:
return $default(_that.applied,_that.couponCode,_that.couponError,_that.totals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CouponBreakdown implements CouponBreakdown {
  const _CouponBreakdown({this.applied = false, this.couponCode, this.couponError, this.totals});
  factory _CouponBreakdown.fromJson(Map<String, dynamic> json) => _$CouponBreakdownFromJson(json);

@override@JsonKey() final  bool applied;
@override final  String? couponCode;
/// Set when the applied coupon no longer works for the cart.
@override final  CouponError? couponError;
@override final  OrderTotals? totals;

/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CouponBreakdownCopyWith<_CouponBreakdown> get copyWith => __$CouponBreakdownCopyWithImpl<_CouponBreakdown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CouponBreakdownToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CouponBreakdown&&(identical(other.applied, applied) || other.applied == applied)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.couponError, couponError) || other.couponError == couponError)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,applied,couponCode,couponError,totals);
}

@override
String toString() {
    return 'CouponBreakdown(applied: $applied, couponCode: $couponCode, couponError: $couponError, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$CouponBreakdownCopyWith<$Res> implements $CouponBreakdownCopyWith<$Res> {
  factory _$CouponBreakdownCopyWith(_CouponBreakdown value, $Res Function(_CouponBreakdown) _then) = __$CouponBreakdownCopyWithImpl;
@override @useResult
$Res call({
 bool applied, String? couponCode, CouponError? couponError, OrderTotals? totals
});


@override $CouponErrorCopyWith<$Res>? get couponError;@override $OrderTotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class __$CouponBreakdownCopyWithImpl<$Res>
    implements _$CouponBreakdownCopyWith<$Res> {
  __$CouponBreakdownCopyWithImpl(this._self, this._then);

  final _CouponBreakdown _self;
  final $Res Function(_CouponBreakdown) _then;

/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applied = null,Object? couponCode = freezed,Object? couponError = freezed,Object? totals = freezed,}) {
  return _then(_CouponBreakdown(
applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as bool,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,couponError: freezed == couponError ? _self.couponError : couponError // ignore: cast_nullable_to_non_nullable
as CouponError?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as OrderTotals?,
  ));
}

/// Create a copy of CouponBreakdown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CouponErrorCopyWith<$Res>? get couponError {
    if (_self.couponError == null) {
    return null;
  }

  return $CouponErrorCopyWith<$Res>(_self.couponError!, (value) {
    return _then(_self.copyWith(couponError: value));
  });
}/// Create a copy of CouponBreakdown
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

// dart format on
