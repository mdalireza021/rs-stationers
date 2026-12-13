// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picture.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Picture {

@JsonKey(fromJson: _id) int? get id; String? get imageUrl; String? get thumbImageUrl; String? get fullSizeImageUrl; String? get title; String? get alternateText;
/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PictureCopyWith<Picture> get copyWith => _$PictureCopyWithImpl<Picture>(this as Picture, _$identity);

  /// Serializes this Picture to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Picture;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Picture&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.thumbImageUrl, _this.thumbImageUrl) || other.thumbImageUrl == _this.thumbImageUrl)&&(identical(other.fullSizeImageUrl, _this.fullSizeImageUrl) || other.fullSizeImageUrl == _this.fullSizeImageUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.alternateText, _this.alternateText) || other.alternateText == _this.alternateText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Picture;
  return Object.hash(runtimeType,_this.id,_this.imageUrl,_this.thumbImageUrl,_this.fullSizeImageUrl,_this.title,_this.alternateText);
}

@override
String toString() {
  final _this = this as Picture;
  return 'Picture(id: ${_this.id}, imageUrl: ${_this.imageUrl}, thumbImageUrl: ${_this.thumbImageUrl}, fullSizeImageUrl: ${_this.fullSizeImageUrl}, title: ${_this.title}, alternateText: ${_this.alternateText})';
}


}

/// @nodoc
abstract mixin class $PictureCopyWith<$Res>  {
  factory $PictureCopyWith(Picture value, $Res Function(Picture) _then) = _$PictureCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) int? id, String? imageUrl, String? thumbImageUrl, String? fullSizeImageUrl, String? title, String? alternateText
});




}
/// @nodoc
class _$PictureCopyWithImpl<$Res>
    implements $PictureCopyWith<$Res> {
  _$PictureCopyWithImpl(this._self, this._then);

  final Picture _self;
  final $Res Function(Picture) _then;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? imageUrl = freezed,Object? thumbImageUrl = freezed,Object? fullSizeImageUrl = freezed,Object? title = freezed,Object? alternateText = freezed,}) {
  return _then(Picture(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbImageUrl: freezed == thumbImageUrl ? _self.thumbImageUrl : thumbImageUrl // ignore: cast_nullable_to_non_nullable
as String?,fullSizeImageUrl: freezed == fullSizeImageUrl ? _self.fullSizeImageUrl : fullSizeImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,alternateText: freezed == alternateText ? _self.alternateText : alternateText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Picture].
extension PicturePatterns on Picture {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Picture value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Picture() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Picture value)  $default,){
final _that = this;
switch (_that) {
case _Picture():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Picture value)?  $default,){
final _that = this;
switch (_that) {
case _Picture() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  int? id,  String? imageUrl,  String? thumbImageUrl,  String? fullSizeImageUrl,  String? title,  String? alternateText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Picture() when $default != null:
return $default(_that.id,_that.imageUrl,_that.thumbImageUrl,_that.fullSizeImageUrl,_that.title,_that.alternateText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  int? id,  String? imageUrl,  String? thumbImageUrl,  String? fullSizeImageUrl,  String? title,  String? alternateText)  $default,) {final _that = this;
switch (_that) {
case _Picture():
return $default(_that.id,_that.imageUrl,_that.thumbImageUrl,_that.fullSizeImageUrl,_that.title,_that.alternateText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  int? id,  String? imageUrl,  String? thumbImageUrl,  String? fullSizeImageUrl,  String? title,  String? alternateText)?  $default,) {final _that = this;
switch (_that) {
case _Picture() when $default != null:
return $default(_that.id,_that.imageUrl,_that.thumbImageUrl,_that.fullSizeImageUrl,_that.title,_that.alternateText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Picture implements Picture {
  const _Picture({@JsonKey(fromJson: _id) this.id, this.imageUrl, this.thumbImageUrl, this.fullSizeImageUrl, this.title, this.alternateText});
  factory _Picture.fromJson(Map<String, dynamic> json) => _$PictureFromJson(json);

@override@JsonKey(fromJson: _id) final  int? id;
@override final  String? imageUrl;
@override final  String? thumbImageUrl;
@override final  String? fullSizeImageUrl;
@override final  String? title;
@override final  String? alternateText;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PictureCopyWith<_Picture> get copyWith => __$PictureCopyWithImpl<_Picture>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PictureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Picture&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.thumbImageUrl, thumbImageUrl) || other.thumbImageUrl == thumbImageUrl)&&(identical(other.fullSizeImageUrl, fullSizeImageUrl) || other.fullSizeImageUrl == fullSizeImageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.alternateText, alternateText) || other.alternateText == alternateText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,imageUrl,thumbImageUrl,fullSizeImageUrl,title,alternateText);
}

@override
String toString() {
    return 'Picture(id: $id, imageUrl: $imageUrl, thumbImageUrl: $thumbImageUrl, fullSizeImageUrl: $fullSizeImageUrl, title: $title, alternateText: $alternateText)';
}


}

/// @nodoc
abstract mixin class _$PictureCopyWith<$Res> implements $PictureCopyWith<$Res> {
  factory _$PictureCopyWith(_Picture value, $Res Function(_Picture) _then) = __$PictureCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) int? id, String? imageUrl, String? thumbImageUrl, String? fullSizeImageUrl, String? title, String? alternateText
});




}
/// @nodoc
class __$PictureCopyWithImpl<$Res>
    implements _$PictureCopyWith<$Res> {
  __$PictureCopyWithImpl(this._self, this._then);

  final _Picture _self;
  final $Res Function(_Picture) _then;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? imageUrl = freezed,Object? thumbImageUrl = freezed,Object? fullSizeImageUrl = freezed,Object? title = freezed,Object? alternateText = freezed,}) {
  return _then(_Picture(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbImageUrl: freezed == thumbImageUrl ? _self.thumbImageUrl : thumbImageUrl // ignore: cast_nullable_to_non_nullable
as String?,fullSizeImageUrl: freezed == fullSizeImageUrl ? _self.fullSizeImageUrl : fullSizeImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,alternateText: freezed == alternateText ? _self.alternateText : alternateText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
