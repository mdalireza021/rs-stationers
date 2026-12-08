// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Wishlist {

 List<LineItem> get items; int get totalWishlistProducts;
/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistCopyWith<Wishlist> get copyWith => _$WishlistCopyWithImpl<Wishlist>(this as Wishlist, _$identity);

  /// Serializes this Wishlist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Wishlist;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Wishlist&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.totalWishlistProducts, _this.totalWishlistProducts) || other.totalWishlistProducts == _this.totalWishlistProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Wishlist;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.totalWishlistProducts);
}

@override
String toString() {
  final _this = this as Wishlist;
  return 'Wishlist(items: ${_this.items}, totalWishlistProducts: ${_this.totalWishlistProducts})';
}


}

/// @nodoc
abstract mixin class $WishlistCopyWith<$Res>  {
  factory $WishlistCopyWith(Wishlist value, $Res Function(Wishlist) _then) = _$WishlistCopyWithImpl;
@useResult
$Res call({
 List<LineItem> items, int totalWishlistProducts
});




}
/// @nodoc
class _$WishlistCopyWithImpl<$Res>
    implements $WishlistCopyWith<$Res> {
  _$WishlistCopyWithImpl(this._self, this._then);

  final Wishlist _self;
  final $Res Function(Wishlist) _then;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalWishlistProducts = null,}) {
  return _then(Wishlist(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,totalWishlistProducts: null == totalWishlistProducts ? _self.totalWishlistProducts : totalWishlistProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Wishlist].
extension WishlistPatterns on Wishlist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Wishlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Wishlist value)  $default,){
final _that = this;
switch (_that) {
case _Wishlist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Wishlist value)?  $default,){
final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LineItem> items,  int totalWishlistProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
return $default(_that.items,_that.totalWishlistProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LineItem> items,  int totalWishlistProducts)  $default,) {final _that = this;
switch (_that) {
case _Wishlist():
return $default(_that.items,_that.totalWishlistProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LineItem> items,  int totalWishlistProducts)?  $default,) {final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
return $default(_that.items,_that.totalWishlistProducts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Wishlist extends Wishlist {
  const _Wishlist({ List<LineItem> items = const <LineItem>[], this.totalWishlistProducts = 0}): _items = items,super._();
  factory _Wishlist.fromJson(Map<String, dynamic> json) => _$WishlistFromJson(json);

 final  List<LineItem> _items;
@override@JsonKey() List<LineItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalWishlistProducts;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistCopyWith<_Wishlist> get copyWith => __$WishlistCopyWithImpl<_Wishlist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishlistToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Wishlist&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.totalWishlistProducts, totalWishlistProducts) || other.totalWishlistProducts == totalWishlistProducts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalWishlistProducts);
}

@override
String toString() {
    return 'Wishlist(items: $items, totalWishlistProducts: $totalWishlistProducts)';
}


}

/// @nodoc
abstract mixin class _$WishlistCopyWith<$Res> implements $WishlistCopyWith<$Res> {
  factory _$WishlistCopyWith(_Wishlist value, $Res Function(_Wishlist) _then) = __$WishlistCopyWithImpl;
@override @useResult
$Res call({
 List<LineItem> items, int totalWishlistProducts
});




}
/// @nodoc
class __$WishlistCopyWithImpl<$Res>
    implements _$WishlistCopyWith<$Res> {
  __$WishlistCopyWithImpl(this._self, this._then);

  final _Wishlist _self;
  final $Res Function(_Wishlist) _then;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalWishlistProducts = null,}) {
  return _then(_Wishlist(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LineItem>,totalWishlistProducts: null == totalWishlistProducts ? _self.totalWishlistProducts : totalWishlistProducts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
