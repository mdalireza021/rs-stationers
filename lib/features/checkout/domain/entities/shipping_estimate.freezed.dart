// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipping_estimate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShippingEstimate {

 List<ShippingOption> get shippingOptions; bool get isFreeShipping; num? get amountToFreeShipping; String? get formattedAmountToFreeShipping; List<String> get warnings;
/// Create a copy of ShippingEstimate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingEstimateCopyWith<ShippingEstimate> get copyWith => _$ShippingEstimateCopyWithImpl<ShippingEstimate>(this as ShippingEstimate, _$identity);

  /// Serializes this ShippingEstimate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShippingEstimate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingEstimate&&const DeepCollectionEquality().equals(other.shippingOptions, _this.shippingOptions)&&(identical(other.isFreeShipping, _this.isFreeShipping) || other.isFreeShipping == _this.isFreeShipping)&&(identical(other.amountToFreeShipping, _this.amountToFreeShipping) || other.amountToFreeShipping == _this.amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, _this.formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == _this.formattedAmountToFreeShipping)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShippingEstimate;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shippingOptions),_this.isFreeShipping,_this.amountToFreeShipping,_this.formattedAmountToFreeShipping,const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as ShippingEstimate;
  return 'ShippingEstimate(shippingOptions: ${_this.shippingOptions}, isFreeShipping: ${_this.isFreeShipping}, amountToFreeShipping: ${_this.amountToFreeShipping}, formattedAmountToFreeShipping: ${_this.formattedAmountToFreeShipping}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $ShippingEstimateCopyWith<$Res>  {
  factory $ShippingEstimateCopyWith(ShippingEstimate value, $Res Function(ShippingEstimate) _then) = _$ShippingEstimateCopyWithImpl;
@useResult
$Res call({
 List<ShippingOption> shippingOptions, bool isFreeShipping, num? amountToFreeShipping, String? formattedAmountToFreeShipping, List<String> warnings
});




}
/// @nodoc
class _$ShippingEstimateCopyWithImpl<$Res>
    implements $ShippingEstimateCopyWith<$Res> {
  _$ShippingEstimateCopyWithImpl(this._self, this._then);

  final ShippingEstimate _self;
  final $Res Function(ShippingEstimate) _then;

/// Create a copy of ShippingEstimate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shippingOptions = null,Object? isFreeShipping = null,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? warnings = null,}) {
  return _then(ShippingEstimate(
shippingOptions: null == shippingOptions ? _self.shippingOptions : shippingOptions // ignore: cast_nullable_to_non_nullable
as List<ShippingOption>,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShippingEstimate].
extension ShippingEstimatePatterns on ShippingEstimate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingEstimate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingEstimate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingEstimate value)  $default,){
final _that = this;
switch (_that) {
case _ShippingEstimate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingEstimate value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingEstimate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShippingOption> shippingOptions,  bool isFreeShipping,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShippingEstimate() when $default != null:
return $default(_that.shippingOptions,_that.isFreeShipping,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShippingOption> shippingOptions,  bool isFreeShipping,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _ShippingEstimate():
return $default(_that.shippingOptions,_that.isFreeShipping,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShippingOption> shippingOptions,  bool isFreeShipping,  num? amountToFreeShipping,  String? formattedAmountToFreeShipping,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _ShippingEstimate() when $default != null:
return $default(_that.shippingOptions,_that.isFreeShipping,_that.amountToFreeShipping,_that.formattedAmountToFreeShipping,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShippingEstimate implements ShippingEstimate {
  const _ShippingEstimate({ List<ShippingOption> shippingOptions = const <ShippingOption>[], this.isFreeShipping = false, this.amountToFreeShipping, this.formattedAmountToFreeShipping,  List<String> warnings = const <String>[]}): _shippingOptions = shippingOptions,_warnings = warnings;
  factory _ShippingEstimate.fromJson(Map<String, dynamic> json) => _$ShippingEstimateFromJson(json);

 final  List<ShippingOption> _shippingOptions;
@override@JsonKey() List<ShippingOption> get shippingOptions {
  if (_shippingOptions is EqualUnmodifiableListView) return _shippingOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shippingOptions);
}

@override@JsonKey() final  bool isFreeShipping;
@override final  num? amountToFreeShipping;
@override final  String? formattedAmountToFreeShipping;
 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}


/// Create a copy of ShippingEstimate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingEstimateCopyWith<_ShippingEstimate> get copyWith => __$ShippingEstimateCopyWithImpl<_ShippingEstimate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShippingEstimateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingEstimate&&const DeepCollectionEquality().equals(other.shippingOptions, _shippingOptions)&&(identical(other.isFreeShipping, isFreeShipping) || other.isFreeShipping == isFreeShipping)&&(identical(other.amountToFreeShipping, amountToFreeShipping) || other.amountToFreeShipping == amountToFreeShipping)&&(identical(other.formattedAmountToFreeShipping, formattedAmountToFreeShipping) || other.formattedAmountToFreeShipping == formattedAmountToFreeShipping)&&const DeepCollectionEquality().equals(other.warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shippingOptions),isFreeShipping,amountToFreeShipping,formattedAmountToFreeShipping,const DeepCollectionEquality().hash(_warnings));
}

@override
String toString() {
    return 'ShippingEstimate(shippingOptions: $shippingOptions, isFreeShipping: $isFreeShipping, amountToFreeShipping: $amountToFreeShipping, formattedAmountToFreeShipping: $formattedAmountToFreeShipping, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$ShippingEstimateCopyWith<$Res> implements $ShippingEstimateCopyWith<$Res> {
  factory _$ShippingEstimateCopyWith(_ShippingEstimate value, $Res Function(_ShippingEstimate) _then) = __$ShippingEstimateCopyWithImpl;
@override @useResult
$Res call({
 List<ShippingOption> shippingOptions, bool isFreeShipping, num? amountToFreeShipping, String? formattedAmountToFreeShipping, List<String> warnings
});




}
/// @nodoc
class __$ShippingEstimateCopyWithImpl<$Res>
    implements _$ShippingEstimateCopyWith<$Res> {
  __$ShippingEstimateCopyWithImpl(this._self, this._then);

  final _ShippingEstimate _self;
  final $Res Function(_ShippingEstimate) _then;

/// Create a copy of ShippingEstimate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shippingOptions = null,Object? isFreeShipping = null,Object? amountToFreeShipping = freezed,Object? formattedAmountToFreeShipping = freezed,Object? warnings = null,}) {
  return _then(_ShippingEstimate(
shippingOptions: null == shippingOptions ? _self._shippingOptions : shippingOptions // ignore: cast_nullable_to_non_nullable
as List<ShippingOption>,isFreeShipping: null == isFreeShipping ? _self.isFreeShipping : isFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,amountToFreeShipping: freezed == amountToFreeShipping ? _self.amountToFreeShipping : amountToFreeShipping // ignore: cast_nullable_to_non_nullable
as num?,formattedAmountToFreeShipping: freezed == formattedAmountToFreeShipping ? _self.formattedAmountToFreeShipping : formattedAmountToFreeShipping // ignore: cast_nullable_to_non_nullable
as String?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ShippingOption {

 int get shippingMethodId; String get name; String? get description; String? get formattedRate;
/// Create a copy of ShippingOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingOptionCopyWith<ShippingOption> get copyWith => _$ShippingOptionCopyWithImpl<ShippingOption>(this as ShippingOption, _$identity);

  /// Serializes this ShippingOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShippingOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingOption&&(identical(other.shippingMethodId, _this.shippingMethodId) || other.shippingMethodId == _this.shippingMethodId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.formattedRate, _this.formattedRate) || other.formattedRate == _this.formattedRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShippingOption;
  return Object.hash(runtimeType,_this.shippingMethodId,_this.name,_this.description,_this.formattedRate);
}

@override
String toString() {
  final _this = this as ShippingOption;
  return 'ShippingOption(shippingMethodId: ${_this.shippingMethodId}, name: ${_this.name}, description: ${_this.description}, formattedRate: ${_this.formattedRate})';
}


}

/// @nodoc
abstract mixin class $ShippingOptionCopyWith<$Res>  {
  factory $ShippingOptionCopyWith(ShippingOption value, $Res Function(ShippingOption) _then) = _$ShippingOptionCopyWithImpl;
@useResult
$Res call({
 int shippingMethodId, String name, String? description, String? formattedRate
});




}
/// @nodoc
class _$ShippingOptionCopyWithImpl<$Res>
    implements $ShippingOptionCopyWith<$Res> {
  _$ShippingOptionCopyWithImpl(this._self, this._then);

  final ShippingOption _self;
  final $Res Function(ShippingOption) _then;

/// Create a copy of ShippingOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shippingMethodId = null,Object? name = null,Object? description = freezed,Object? formattedRate = freezed,}) {
  return _then(ShippingOption(
shippingMethodId: null == shippingMethodId ? _self.shippingMethodId : shippingMethodId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,formattedRate: freezed == formattedRate ? _self.formattedRate : formattedRate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShippingOption].
extension ShippingOptionPatterns on ShippingOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingOption value)  $default,){
final _that = this;
switch (_that) {
case _ShippingOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingOption value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int shippingMethodId,  String name,  String? description,  String? formattedRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShippingOption() when $default != null:
return $default(_that.shippingMethodId,_that.name,_that.description,_that.formattedRate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int shippingMethodId,  String name,  String? description,  String? formattedRate)  $default,) {final _that = this;
switch (_that) {
case _ShippingOption():
return $default(_that.shippingMethodId,_that.name,_that.description,_that.formattedRate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int shippingMethodId,  String name,  String? description,  String? formattedRate)?  $default,) {final _that = this;
switch (_that) {
case _ShippingOption() when $default != null:
return $default(_that.shippingMethodId,_that.name,_that.description,_that.formattedRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShippingOption implements ShippingOption {
  const _ShippingOption({required this.shippingMethodId, required this.name, this.description, this.formattedRate});
  factory _ShippingOption.fromJson(Map<String, dynamic> json) => _$ShippingOptionFromJson(json);

@override final  int shippingMethodId;
@override final  String name;
@override final  String? description;
@override final  String? formattedRate;

/// Create a copy of ShippingOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingOptionCopyWith<_ShippingOption> get copyWith => __$ShippingOptionCopyWithImpl<_ShippingOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShippingOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingOption&&(identical(other.shippingMethodId, shippingMethodId) || other.shippingMethodId == shippingMethodId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.formattedRate, formattedRate) || other.formattedRate == formattedRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shippingMethodId,name,description,formattedRate);
}

@override
String toString() {
    return 'ShippingOption(shippingMethodId: $shippingMethodId, name: $name, description: $description, formattedRate: $formattedRate)';
}


}

/// @nodoc
abstract mixin class _$ShippingOptionCopyWith<$Res> implements $ShippingOptionCopyWith<$Res> {
  factory _$ShippingOptionCopyWith(_ShippingOption value, $Res Function(_ShippingOption) _then) = __$ShippingOptionCopyWithImpl;
@override @useResult
$Res call({
 int shippingMethodId, String name, String? description, String? formattedRate
});




}
/// @nodoc
class __$ShippingOptionCopyWithImpl<$Res>
    implements _$ShippingOptionCopyWith<$Res> {
  __$ShippingOptionCopyWithImpl(this._self, this._then);

  final _ShippingOption _self;
  final $Res Function(_ShippingOption) _then;

/// Create a copy of ShippingOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shippingMethodId = null,Object? name = null,Object? description = freezed,Object? formattedRate = freezed,}) {
  return _then(_ShippingOption(
shippingMethodId: null == shippingMethodId ? _self.shippingMethodId : shippingMethodId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,formattedRate: freezed == formattedRate ? _self.formattedRate : formattedRate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
