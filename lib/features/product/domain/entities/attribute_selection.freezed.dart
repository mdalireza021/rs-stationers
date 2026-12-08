// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attribute_selection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttributeSelection {

 int get attributeId; List<int> get valueIds;
/// Create a copy of AttributeSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttributeSelectionCopyWith<AttributeSelection> get copyWith => _$AttributeSelectionCopyWithImpl<AttributeSelection>(this as AttributeSelection, _$identity);

  /// Serializes this AttributeSelection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttributeSelection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttributeSelection&&(identical(other.attributeId, _this.attributeId) || other.attributeId == _this.attributeId)&&const DeepCollectionEquality().equals(other.valueIds, _this.valueIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttributeSelection;
  return Object.hash(runtimeType,_this.attributeId,const DeepCollectionEquality().hash(_this.valueIds));
}

@override
String toString() {
  final _this = this as AttributeSelection;
  return 'AttributeSelection(attributeId: ${_this.attributeId}, valueIds: ${_this.valueIds})';
}


}

/// @nodoc
abstract mixin class $AttributeSelectionCopyWith<$Res>  {
  factory $AttributeSelectionCopyWith(AttributeSelection value, $Res Function(AttributeSelection) _then) = _$AttributeSelectionCopyWithImpl;
@useResult
$Res call({
 int attributeId, List<int> valueIds
});




}
/// @nodoc
class _$AttributeSelectionCopyWithImpl<$Res>
    implements $AttributeSelectionCopyWith<$Res> {
  _$AttributeSelectionCopyWithImpl(this._self, this._then);

  final AttributeSelection _self;
  final $Res Function(AttributeSelection) _then;

/// Create a copy of AttributeSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attributeId = null,Object? valueIds = null,}) {
  return _then(AttributeSelection(
attributeId: null == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int,valueIds: null == valueIds ? _self.valueIds : valueIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [AttributeSelection].
extension AttributeSelectionPatterns on AttributeSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttributeSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttributeSelection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttributeSelection value)  $default,){
final _that = this;
switch (_that) {
case _AttributeSelection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttributeSelection value)?  $default,){
final _that = this;
switch (_that) {
case _AttributeSelection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int attributeId,  List<int> valueIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttributeSelection() when $default != null:
return $default(_that.attributeId,_that.valueIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int attributeId,  List<int> valueIds)  $default,) {final _that = this;
switch (_that) {
case _AttributeSelection():
return $default(_that.attributeId,_that.valueIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int attributeId,  List<int> valueIds)?  $default,) {final _that = this;
switch (_that) {
case _AttributeSelection() when $default != null:
return $default(_that.attributeId,_that.valueIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttributeSelection implements AttributeSelection {
  const _AttributeSelection({required this.attributeId,  List<int> valueIds = const <int>[]}): _valueIds = valueIds;
  factory _AttributeSelection.fromJson(Map<String, dynamic> json) => _$AttributeSelectionFromJson(json);

@override final  int attributeId;
 final  List<int> _valueIds;
@override@JsonKey() List<int> get valueIds {
  if (_valueIds is EqualUnmodifiableListView) return _valueIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_valueIds);
}


/// Create a copy of AttributeSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttributeSelectionCopyWith<_AttributeSelection> get copyWith => __$AttributeSelectionCopyWithImpl<_AttributeSelection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttributeSelectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttributeSelection&&(identical(other.attributeId, attributeId) || other.attributeId == attributeId)&&const DeepCollectionEquality().equals(other.valueIds, _valueIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,attributeId,const DeepCollectionEquality().hash(_valueIds));
}

@override
String toString() {
    return 'AttributeSelection(attributeId: $attributeId, valueIds: $valueIds)';
}


}

/// @nodoc
abstract mixin class _$AttributeSelectionCopyWith<$Res> implements $AttributeSelectionCopyWith<$Res> {
  factory _$AttributeSelectionCopyWith(_AttributeSelection value, $Res Function(_AttributeSelection) _then) = __$AttributeSelectionCopyWithImpl;
@override @useResult
$Res call({
 int attributeId, List<int> valueIds
});




}
/// @nodoc
class __$AttributeSelectionCopyWithImpl<$Res>
    implements _$AttributeSelectionCopyWith<$Res> {
  __$AttributeSelectionCopyWithImpl(this._self, this._then);

  final _AttributeSelection _self;
  final $Res Function(_AttributeSelection) _then;

/// Create a copy of AttributeSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attributeId = null,Object? valueIds = null,}) {
  return _then(_AttributeSelection(
attributeId: null == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int,valueIds: null == valueIds ? _self._valueIds : valueIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
