// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_form.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutAddress {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutAddress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CheckoutAddress()';
}


}

/// @nodoc
class $CheckoutAddressCopyWith<$Res>  {
$CheckoutAddressCopyWith(CheckoutAddress _, $Res Function(CheckoutAddress) __);
}


/// Adds pattern-matching-related methods to [CheckoutAddress].
extension CheckoutAddressPatterns on CheckoutAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SavedAddress value)?  saved,TResult Function( TypedAddress value)?  typed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SavedAddress() when saved != null:
return saved(_that);case TypedAddress() when typed != null:
return typed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SavedAddress value)  saved,required TResult Function( TypedAddress value)  typed,}){
final _that = this;
switch (_that) {
case SavedAddress():
return saved(_that);case TypedAddress():
return typed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SavedAddress value)?  saved,TResult? Function( TypedAddress value)?  typed,}){
final _that = this;
switch (_that) {
case SavedAddress() when saved != null:
return saved(_that);case TypedAddress() when typed != null:
return typed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  saved,TResult Function( Address address)?  typed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SavedAddress() when saved != null:
return saved(_that.id);case TypedAddress() when typed != null:
return typed(_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  saved,required TResult Function( Address address)  typed,}) {final _that = this;
switch (_that) {
case SavedAddress():
return saved(_that.id);case TypedAddress():
return typed(_that.address);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  saved,TResult? Function( Address address)?  typed,}) {final _that = this;
switch (_that) {
case SavedAddress() when saved != null:
return saved(_that.id);case TypedAddress() when typed != null:
return typed(_that.address);case _:
  return null;

}
}

}

/// @nodoc


class SavedAddress implements CheckoutAddress {
  const SavedAddress(this.id);
  

 final  int id;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedAddressCopyWith<SavedAddress> get copyWith => _$SavedAddressCopyWithImpl<SavedAddress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedAddress&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'CheckoutAddress.saved(id: $id)';
}


}

/// @nodoc
abstract mixin class $SavedAddressCopyWith<$Res> implements $CheckoutAddressCopyWith<$Res> {
  factory $SavedAddressCopyWith(SavedAddress value, $Res Function(SavedAddress) _then) = _$SavedAddressCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SavedAddressCopyWithImpl<$Res>
    implements $SavedAddressCopyWith<$Res> {
  _$SavedAddressCopyWithImpl(this._self, this._then);

  final SavedAddress _self;
  final $Res Function(SavedAddress) _then;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SavedAddress(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TypedAddress implements CheckoutAddress {
  const TypedAddress(this.address);
  

 final  Address address;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypedAddressCopyWith<TypedAddress> get copyWith => _$TypedAddressCopyWithImpl<TypedAddress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TypedAddress&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,address);
}

@override
String toString() {
    return 'CheckoutAddress.typed(address: $address)';
}


}

/// @nodoc
abstract mixin class $TypedAddressCopyWith<$Res> implements $CheckoutAddressCopyWith<$Res> {
  factory $TypedAddressCopyWith(TypedAddress value, $Res Function(TypedAddress) _then) = _$TypedAddressCopyWithImpl;
@useResult
$Res call({
 Address address
});


$AddressCopyWith<$Res> get address;

}
/// @nodoc
class _$TypedAddressCopyWithImpl<$Res>
    implements $TypedAddressCopyWith<$Res> {
  _$TypedAddressCopyWithImpl(this._self, this._then);

  final TypedAddress _self;
  final $Res Function(TypedAddress) _then;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(TypedAddress(
null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,
  ));
}

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

/// @nodoc
mixin _$CheckoutForm {

 CheckoutAddress get shipping;/// Null bills the delivery address.
 CheckoutAddress? get billing; int get shippingMethodId; String? get customerNote;
/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutFormCopyWith<CheckoutForm> get copyWith => _$CheckoutFormCopyWithImpl<CheckoutForm>(this as CheckoutForm, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutForm;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutForm&&(identical(other.shipping, _this.shipping) || other.shipping == _this.shipping)&&(identical(other.billing, _this.billing) || other.billing == _this.billing)&&(identical(other.shippingMethodId, _this.shippingMethodId) || other.shippingMethodId == _this.shippingMethodId)&&(identical(other.customerNote, _this.customerNote) || other.customerNote == _this.customerNote));
}


@override
int get hashCode {
  final _this = this as CheckoutForm;
  return Object.hash(runtimeType,_this.shipping,_this.billing,_this.shippingMethodId,_this.customerNote);
}

@override
String toString() {
  final _this = this as CheckoutForm;
  return 'CheckoutForm(shipping: ${_this.shipping}, billing: ${_this.billing}, shippingMethodId: ${_this.shippingMethodId}, customerNote: ${_this.customerNote})';
}


}

/// @nodoc
abstract mixin class $CheckoutFormCopyWith<$Res>  {
  factory $CheckoutFormCopyWith(CheckoutForm value, $Res Function(CheckoutForm) _then) = _$CheckoutFormCopyWithImpl;
@useResult
$Res call({
 CheckoutAddress shipping, CheckoutAddress? billing, int shippingMethodId, String? customerNote
});


$CheckoutAddressCopyWith<$Res> get shipping;$CheckoutAddressCopyWith<$Res>? get billing;

}
/// @nodoc
class _$CheckoutFormCopyWithImpl<$Res>
    implements $CheckoutFormCopyWith<$Res> {
  _$CheckoutFormCopyWithImpl(this._self, this._then);

  final CheckoutForm _self;
  final $Res Function(CheckoutForm) _then;

/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shipping = null,Object? billing = freezed,Object? shippingMethodId = null,Object? customerNote = freezed,}) {
  return _then(CheckoutForm(
shipping: null == shipping ? _self.shipping : shipping // ignore: cast_nullable_to_non_nullable
as CheckoutAddress,billing: freezed == billing ? _self.billing : billing // ignore: cast_nullable_to_non_nullable
as CheckoutAddress?,shippingMethodId: null == shippingMethodId ? _self.shippingMethodId : shippingMethodId // ignore: cast_nullable_to_non_nullable
as int,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res> get shipping {
  
  return $CheckoutAddressCopyWith<$Res>(_self.shipping, (value) {
    return _then(_self.copyWith(shipping: value));
  });
}/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res>? get billing {
    if (_self.billing == null) {
    return null;
  }

  return $CheckoutAddressCopyWith<$Res>(_self.billing!, (value) {
    return _then(_self.copyWith(billing: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutForm].
extension CheckoutFormPatterns on CheckoutForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutForm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutForm value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutForm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutForm value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutForm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckoutAddress shipping,  CheckoutAddress? billing,  int shippingMethodId,  String? customerNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutForm() when $default != null:
return $default(_that.shipping,_that.billing,_that.shippingMethodId,_that.customerNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckoutAddress shipping,  CheckoutAddress? billing,  int shippingMethodId,  String? customerNote)  $default,) {final _that = this;
switch (_that) {
case _CheckoutForm():
return $default(_that.shipping,_that.billing,_that.shippingMethodId,_that.customerNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckoutAddress shipping,  CheckoutAddress? billing,  int shippingMethodId,  String? customerNote)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutForm() when $default != null:
return $default(_that.shipping,_that.billing,_that.shippingMethodId,_that.customerNote);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutForm extends CheckoutForm {
  const _CheckoutForm({required this.shipping, this.billing, required this.shippingMethodId, this.customerNote}): super._();
  

@override final  CheckoutAddress shipping;
/// Null bills the delivery address.
@override final  CheckoutAddress? billing;
@override final  int shippingMethodId;
@override final  String? customerNote;

/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutFormCopyWith<_CheckoutForm> get copyWith => __$CheckoutFormCopyWithImpl<_CheckoutForm>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutForm&&(identical(other.shipping, shipping) || other.shipping == shipping)&&(identical(other.billing, billing) || other.billing == billing)&&(identical(other.shippingMethodId, shippingMethodId) || other.shippingMethodId == shippingMethodId)&&(identical(other.customerNote, customerNote) || other.customerNote == customerNote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shipping,billing,shippingMethodId,customerNote);
}

@override
String toString() {
    return 'CheckoutForm(shipping: $shipping, billing: $billing, shippingMethodId: $shippingMethodId, customerNote: $customerNote)';
}


}

/// @nodoc
abstract mixin class _$CheckoutFormCopyWith<$Res> implements $CheckoutFormCopyWith<$Res> {
  factory _$CheckoutFormCopyWith(_CheckoutForm value, $Res Function(_CheckoutForm) _then) = __$CheckoutFormCopyWithImpl;
@override @useResult
$Res call({
 CheckoutAddress shipping, CheckoutAddress? billing, int shippingMethodId, String? customerNote
});


@override $CheckoutAddressCopyWith<$Res> get shipping;@override $CheckoutAddressCopyWith<$Res>? get billing;

}
/// @nodoc
class __$CheckoutFormCopyWithImpl<$Res>
    implements _$CheckoutFormCopyWith<$Res> {
  __$CheckoutFormCopyWithImpl(this._self, this._then);

  final _CheckoutForm _self;
  final $Res Function(_CheckoutForm) _then;

/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shipping = null,Object? billing = freezed,Object? shippingMethodId = null,Object? customerNote = freezed,}) {
  return _then(_CheckoutForm(
shipping: null == shipping ? _self.shipping : shipping // ignore: cast_nullable_to_non_nullable
as CheckoutAddress,billing: freezed == billing ? _self.billing : billing // ignore: cast_nullable_to_non_nullable
as CheckoutAddress?,shippingMethodId: null == shippingMethodId ? _self.shippingMethodId : shippingMethodId // ignore: cast_nullable_to_non_nullable
as int,customerNote: freezed == customerNote ? _self.customerNote : customerNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res> get shipping {
  
  return $CheckoutAddressCopyWith<$Res>(_self.shipping, (value) {
    return _then(_self.copyWith(shipping: value));
  });
}/// Create a copy of CheckoutForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res>? get billing {
    if (_self.billing == null) {
    return null;
  }

  return $CheckoutAddressCopyWith<$Res>(_self.billing!, (value) {
    return _then(_self.copyWith(billing: value));
  });
}
}

// dart format on
