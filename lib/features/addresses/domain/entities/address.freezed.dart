// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Address {

 int? get id; bool get isDefaultAddress; int get addressType; String? get fullName; String? get email; String? get phone; int? get countryId; String? get countryName; int? get districtId; String? get districtName; int? get areaId; String? get areaName; String? get streetAddress; String? get zipPostalCode;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Address;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isDefaultAddress, _this.isDefaultAddress) || other.isDefaultAddress == _this.isDefaultAddress)&&(identical(other.addressType, _this.addressType) || other.addressType == _this.addressType)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.countryId, _this.countryId) || other.countryId == _this.countryId)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName)&&(identical(other.districtId, _this.districtId) || other.districtId == _this.districtId)&&(identical(other.districtName, _this.districtName) || other.districtName == _this.districtName)&&(identical(other.areaId, _this.areaId) || other.areaId == _this.areaId)&&(identical(other.areaName, _this.areaName) || other.areaName == _this.areaName)&&(identical(other.streetAddress, _this.streetAddress) || other.streetAddress == _this.streetAddress)&&(identical(other.zipPostalCode, _this.zipPostalCode) || other.zipPostalCode == _this.zipPostalCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Address;
  return Object.hash(runtimeType,_this.id,_this.isDefaultAddress,_this.addressType,_this.fullName,_this.email,_this.phone,_this.countryId,_this.countryName,_this.districtId,_this.districtName,_this.areaId,_this.areaName,_this.streetAddress,_this.zipPostalCode);
}

@override
String toString() {
  final _this = this as Address;
  return 'Address(id: ${_this.id}, isDefaultAddress: ${_this.isDefaultAddress}, addressType: ${_this.addressType}, fullName: ${_this.fullName}, email: ${_this.email}, phone: ${_this.phone}, countryId: ${_this.countryId}, countryName: ${_this.countryName}, districtId: ${_this.districtId}, districtName: ${_this.districtName}, areaId: ${_this.areaId}, areaName: ${_this.areaName}, streetAddress: ${_this.streetAddress}, zipPostalCode: ${_this.zipPostalCode})';
}


}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 int? id, bool isDefaultAddress, int addressType, String? fullName, String? email, String? phone, int? countryId, String? countryName, int? districtId, String? districtName, int? areaId, String? areaName, String? streetAddress, String? zipPostalCode
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? isDefaultAddress = null,Object? addressType = null,Object? fullName = freezed,Object? email = freezed,Object? phone = freezed,Object? countryId = freezed,Object? countryName = freezed,Object? districtId = freezed,Object? districtName = freezed,Object? areaId = freezed,Object? areaName = freezed,Object? streetAddress = freezed,Object? zipPostalCode = freezed,}) {
  return _then(Address(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,isDefaultAddress: null == isDefaultAddress ? _self.isDefaultAddress : isDefaultAddress // ignore: cast_nullable_to_non_nullable
as bool,addressType: null == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as int,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,districtId: freezed == districtId ? _self.districtId : districtId // ignore: cast_nullable_to_non_nullable
as int?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,areaId: freezed == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int?,areaName: freezed == areaName ? _self.areaName : areaName // ignore: cast_nullable_to_non_nullable
as String?,streetAddress: freezed == streetAddress ? _self.streetAddress : streetAddress // ignore: cast_nullable_to_non_nullable
as String?,zipPostalCode: freezed == zipPostalCode ? _self.zipPostalCode : zipPostalCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Address value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Address value)  $default,){
final _that = this;
switch (_that) {
case _Address():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Address value)?  $default,){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  bool isDefaultAddress,  int addressType,  String? fullName,  String? email,  String? phone,  int? countryId,  String? countryName,  int? districtId,  String? districtName,  int? areaId,  String? areaName,  String? streetAddress,  String? zipPostalCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.id,_that.isDefaultAddress,_that.addressType,_that.fullName,_that.email,_that.phone,_that.countryId,_that.countryName,_that.districtId,_that.districtName,_that.areaId,_that.areaName,_that.streetAddress,_that.zipPostalCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  bool isDefaultAddress,  int addressType,  String? fullName,  String? email,  String? phone,  int? countryId,  String? countryName,  int? districtId,  String? districtName,  int? areaId,  String? areaName,  String? streetAddress,  String? zipPostalCode)  $default,) {final _that = this;
switch (_that) {
case _Address():
return $default(_that.id,_that.isDefaultAddress,_that.addressType,_that.fullName,_that.email,_that.phone,_that.countryId,_that.countryName,_that.districtId,_that.districtName,_that.areaId,_that.areaName,_that.streetAddress,_that.zipPostalCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  bool isDefaultAddress,  int addressType,  String? fullName,  String? email,  String? phone,  int? countryId,  String? countryName,  int? districtId,  String? districtName,  int? areaId,  String? areaName,  String? streetAddress,  String? zipPostalCode)?  $default,) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.id,_that.isDefaultAddress,_that.addressType,_that.fullName,_that.email,_that.phone,_that.countryId,_that.countryName,_that.districtId,_that.districtName,_that.areaId,_that.areaName,_that.streetAddress,_that.zipPostalCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Address extends Address {
  const _Address({this.id, this.isDefaultAddress = false, this.addressType = 1, this.fullName, this.email, this.phone, this.countryId, this.countryName, this.districtId, this.districtName, this.areaId, this.areaName, this.streetAddress, this.zipPostalCode}): super._();
  factory _Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);

@override final  int? id;
@override@JsonKey() final  bool isDefaultAddress;
@override@JsonKey() final  int addressType;
@override final  String? fullName;
@override final  String? email;
@override final  String? phone;
@override final  int? countryId;
@override final  String? countryName;
@override final  int? districtId;
@override final  String? districtName;
@override final  int? areaId;
@override final  String? areaName;
@override final  String? streetAddress;
@override final  String? zipPostalCode;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressCopyWith<_Address> get copyWith => __$AddressCopyWithImpl<_Address>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Address&&(identical(other.id, id) || other.id == id)&&(identical(other.isDefaultAddress, isDefaultAddress) || other.isDefaultAddress == isDefaultAddress)&&(identical(other.addressType, addressType) || other.addressType == addressType)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.countryId, countryId) || other.countryId == countryId)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.districtId, districtId) || other.districtId == districtId)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.areaName, areaName) || other.areaName == areaName)&&(identical(other.streetAddress, streetAddress) || other.streetAddress == streetAddress)&&(identical(other.zipPostalCode, zipPostalCode) || other.zipPostalCode == zipPostalCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isDefaultAddress,addressType,fullName,email,phone,countryId,countryName,districtId,districtName,areaId,areaName,streetAddress,zipPostalCode);
}

@override
String toString() {
    return 'Address(id: $id, isDefaultAddress: $isDefaultAddress, addressType: $addressType, fullName: $fullName, email: $email, phone: $phone, countryId: $countryId, countryName: $countryName, districtId: $districtId, districtName: $districtName, areaId: $areaId, areaName: $areaName, streetAddress: $streetAddress, zipPostalCode: $zipPostalCode)';
}


}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) = __$AddressCopyWithImpl;
@override @useResult
$Res call({
 int? id, bool isDefaultAddress, int addressType, String? fullName, String? email, String? phone, int? countryId, String? countryName, int? districtId, String? districtName, int? areaId, String? areaName, String? streetAddress, String? zipPostalCode
});




}
/// @nodoc
class __$AddressCopyWithImpl<$Res>
    implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? isDefaultAddress = null,Object? addressType = null,Object? fullName = freezed,Object? email = freezed,Object? phone = freezed,Object? countryId = freezed,Object? countryName = freezed,Object? districtId = freezed,Object? districtName = freezed,Object? areaId = freezed,Object? areaName = freezed,Object? streetAddress = freezed,Object? zipPostalCode = freezed,}) {
  return _then(_Address(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,isDefaultAddress: null == isDefaultAddress ? _self.isDefaultAddress : isDefaultAddress // ignore: cast_nullable_to_non_nullable
as bool,addressType: null == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as int,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,districtId: freezed == districtId ? _self.districtId : districtId // ignore: cast_nullable_to_non_nullable
as int?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,areaId: freezed == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int?,areaName: freezed == areaName ? _self.areaName : areaName // ignore: cast_nullable_to_non_nullable
as String?,streetAddress: freezed == streetAddress ? _self.streetAddress : streetAddress // ignore: cast_nullable_to_non_nullable
as String?,zipPostalCode: freezed == zipPostalCode ? _self.zipPostalCode : zipPostalCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AddressBook {

 List<Address> get addresses; int get maxAddresses;
/// Create a copy of AddressBook
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressBookCopyWith<AddressBook> get copyWith => _$AddressBookCopyWithImpl<AddressBook>(this as AddressBook, _$identity);

  /// Serializes this AddressBook to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddressBook;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressBook&&const DeepCollectionEquality().equals(other.addresses, _this.addresses)&&(identical(other.maxAddresses, _this.maxAddresses) || other.maxAddresses == _this.maxAddresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddressBook;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.addresses),_this.maxAddresses);
}

@override
String toString() {
  final _this = this as AddressBook;
  return 'AddressBook(addresses: ${_this.addresses}, maxAddresses: ${_this.maxAddresses})';
}


}

/// @nodoc
abstract mixin class $AddressBookCopyWith<$Res>  {
  factory $AddressBookCopyWith(AddressBook value, $Res Function(AddressBook) _then) = _$AddressBookCopyWithImpl;
@useResult
$Res call({
 List<Address> addresses, int maxAddresses
});




}
/// @nodoc
class _$AddressBookCopyWithImpl<$Res>
    implements $AddressBookCopyWith<$Res> {
  _$AddressBookCopyWithImpl(this._self, this._then);

  final AddressBook _self;
  final $Res Function(AddressBook) _then;

/// Create a copy of AddressBook
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addresses = null,Object? maxAddresses = null,}) {
  return _then(AddressBook(
addresses: null == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,maxAddresses: null == maxAddresses ? _self.maxAddresses : maxAddresses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressBook].
extension AddressBookPatterns on AddressBook {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressBook value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressBook() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressBook value)  $default,){
final _that = this;
switch (_that) {
case _AddressBook():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressBook value)?  $default,){
final _that = this;
switch (_that) {
case _AddressBook() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Address> addresses,  int maxAddresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressBook() when $default != null:
return $default(_that.addresses,_that.maxAddresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Address> addresses,  int maxAddresses)  $default,) {final _that = this;
switch (_that) {
case _AddressBook():
return $default(_that.addresses,_that.maxAddresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Address> addresses,  int maxAddresses)?  $default,) {final _that = this;
switch (_that) {
case _AddressBook() when $default != null:
return $default(_that.addresses,_that.maxAddresses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddressBook extends AddressBook {
  const _AddressBook({ List<Address> addresses = const <Address>[], this.maxAddresses = 10}): _addresses = addresses,super._();
  factory _AddressBook.fromJson(Map<String, dynamic> json) => _$AddressBookFromJson(json);

 final  List<Address> _addresses;
@override@JsonKey() List<Address> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

@override@JsonKey() final  int maxAddresses;

/// Create a copy of AddressBook
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressBookCopyWith<_AddressBook> get copyWith => __$AddressBookCopyWithImpl<_AddressBook>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressBookToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressBook&&const DeepCollectionEquality().equals(other.addresses, _addresses)&&(identical(other.maxAddresses, maxAddresses) || other.maxAddresses == maxAddresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_addresses),maxAddresses);
}

@override
String toString() {
    return 'AddressBook(addresses: $addresses, maxAddresses: $maxAddresses)';
}


}

/// @nodoc
abstract mixin class _$AddressBookCopyWith<$Res> implements $AddressBookCopyWith<$Res> {
  factory _$AddressBookCopyWith(_AddressBook value, $Res Function(_AddressBook) _then) = __$AddressBookCopyWithImpl;
@override @useResult
$Res call({
 List<Address> addresses, int maxAddresses
});




}
/// @nodoc
class __$AddressBookCopyWithImpl<$Res>
    implements _$AddressBookCopyWith<$Res> {
  __$AddressBookCopyWithImpl(this._self, this._then);

  final _AddressBook _self;
  final $Res Function(_AddressBook) _then;

/// Create a copy of AddressBook
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addresses = null,Object? maxAddresses = null,}) {
  return _then(_AddressBook(
addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,maxAddresses: null == maxAddresses ? _self.maxAddresses : maxAddresses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
