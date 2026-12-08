// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_slider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeSlider {

 bool get isEnabled; bool get autoPlay; int get autoPlayTimeout; List<Slide> get sliders;
/// Create a copy of HomeSlider
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeSliderCopyWith<HomeSlider> get copyWith => _$HomeSliderCopyWithImpl<HomeSlider>(this as HomeSlider, _$identity);

  /// Serializes this HomeSlider to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeSlider;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSlider&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&(identical(other.autoPlay, _this.autoPlay) || other.autoPlay == _this.autoPlay)&&(identical(other.autoPlayTimeout, _this.autoPlayTimeout) || other.autoPlayTimeout == _this.autoPlayTimeout)&&const DeepCollectionEquality().equals(other.sliders, _this.sliders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeSlider;
  return Object.hash(runtimeType,_this.isEnabled,_this.autoPlay,_this.autoPlayTimeout,const DeepCollectionEquality().hash(_this.sliders));
}

@override
String toString() {
  final _this = this as HomeSlider;
  return 'HomeSlider(isEnabled: ${_this.isEnabled}, autoPlay: ${_this.autoPlay}, autoPlayTimeout: ${_this.autoPlayTimeout}, sliders: ${_this.sliders})';
}


}

/// @nodoc
abstract mixin class $HomeSliderCopyWith<$Res>  {
  factory $HomeSliderCopyWith(HomeSlider value, $Res Function(HomeSlider) _then) = _$HomeSliderCopyWithImpl;
@useResult
$Res call({
 bool isEnabled, bool autoPlay, int autoPlayTimeout, List<Slide> sliders
});




}
/// @nodoc
class _$HomeSliderCopyWithImpl<$Res>
    implements $HomeSliderCopyWith<$Res> {
  _$HomeSliderCopyWithImpl(this._self, this._then);

  final HomeSlider _self;
  final $Res Function(HomeSlider) _then;

/// Create a copy of HomeSlider
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isEnabled = null,Object? autoPlay = null,Object? autoPlayTimeout = null,Object? sliders = null,}) {
  return _then(HomeSlider(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoPlay: null == autoPlay ? _self.autoPlay : autoPlay // ignore: cast_nullable_to_non_nullable
as bool,autoPlayTimeout: null == autoPlayTimeout ? _self.autoPlayTimeout : autoPlayTimeout // ignore: cast_nullable_to_non_nullable
as int,sliders: null == sliders ? _self.sliders : sliders // ignore: cast_nullable_to_non_nullable
as List<Slide>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeSlider].
extension HomeSliderPatterns on HomeSlider {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeSlider value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeSlider() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeSlider value)  $default,){
final _that = this;
switch (_that) {
case _HomeSlider():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeSlider value)?  $default,){
final _that = this;
switch (_that) {
case _HomeSlider() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isEnabled,  bool autoPlay,  int autoPlayTimeout,  List<Slide> sliders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeSlider() when $default != null:
return $default(_that.isEnabled,_that.autoPlay,_that.autoPlayTimeout,_that.sliders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isEnabled,  bool autoPlay,  int autoPlayTimeout,  List<Slide> sliders)  $default,) {final _that = this;
switch (_that) {
case _HomeSlider():
return $default(_that.isEnabled,_that.autoPlay,_that.autoPlayTimeout,_that.sliders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isEnabled,  bool autoPlay,  int autoPlayTimeout,  List<Slide> sliders)?  $default,) {final _that = this;
switch (_that) {
case _HomeSlider() when $default != null:
return $default(_that.isEnabled,_that.autoPlay,_that.autoPlayTimeout,_that.sliders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeSlider implements HomeSlider {
  const _HomeSlider({this.isEnabled = false, this.autoPlay = false, this.autoPlayTimeout = 5,  List<Slide> sliders = const <Slide>[]}): _sliders = sliders;
  factory _HomeSlider.fromJson(Map<String, dynamic> json) => _$HomeSliderFromJson(json);

@override@JsonKey() final  bool isEnabled;
@override@JsonKey() final  bool autoPlay;
@override@JsonKey() final  int autoPlayTimeout;
 final  List<Slide> _sliders;
@override@JsonKey() List<Slide> get sliders {
  if (_sliders is EqualUnmodifiableListView) return _sliders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sliders);
}


/// Create a copy of HomeSlider
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeSliderCopyWith<_HomeSlider> get copyWith => __$HomeSliderCopyWithImpl<_HomeSlider>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeSliderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeSlider&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.autoPlay, autoPlay) || other.autoPlay == autoPlay)&&(identical(other.autoPlayTimeout, autoPlayTimeout) || other.autoPlayTimeout == autoPlayTimeout)&&const DeepCollectionEquality().equals(other.sliders, _sliders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isEnabled,autoPlay,autoPlayTimeout,const DeepCollectionEquality().hash(_sliders));
}

@override
String toString() {
    return 'HomeSlider(isEnabled: $isEnabled, autoPlay: $autoPlay, autoPlayTimeout: $autoPlayTimeout, sliders: $sliders)';
}


}

/// @nodoc
abstract mixin class _$HomeSliderCopyWith<$Res> implements $HomeSliderCopyWith<$Res> {
  factory _$HomeSliderCopyWith(_HomeSlider value, $Res Function(_HomeSlider) _then) = __$HomeSliderCopyWithImpl;
@override @useResult
$Res call({
 bool isEnabled, bool autoPlay, int autoPlayTimeout, List<Slide> sliders
});




}
/// @nodoc
class __$HomeSliderCopyWithImpl<$Res>
    implements _$HomeSliderCopyWith<$Res> {
  __$HomeSliderCopyWithImpl(this._self, this._then);

  final _HomeSlider _self;
  final $Res Function(_HomeSlider) _then;

/// Create a copy of HomeSlider
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isEnabled = null,Object? autoPlay = null,Object? autoPlayTimeout = null,Object? sliders = null,}) {
  return _then(_HomeSlider(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoPlay: null == autoPlay ? _self.autoPlay : autoPlay // ignore: cast_nullable_to_non_nullable
as bool,autoPlayTimeout: null == autoPlayTimeout ? _self.autoPlayTimeout : autoPlayTimeout // ignore: cast_nullable_to_non_nullable
as int,sliders: null == sliders ? _self._sliders : sliders // ignore: cast_nullable_to_non_nullable
as List<Slide>,
  ));
}


}


/// @nodoc
mixin _$Slide {

 int get id; String? get pictureUrl; String? get mobilePictureUrl; String? get title; String? get linkType; int? get entityId; String? get seName; String? get url;
/// Create a copy of Slide
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlideCopyWith<Slide> get copyWith => _$SlideCopyWithImpl<Slide>(this as Slide, _$identity);

  /// Serializes this Slide to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Slide;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Slide&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.pictureUrl, _this.pictureUrl) || other.pictureUrl == _this.pictureUrl)&&(identical(other.mobilePictureUrl, _this.mobilePictureUrl) || other.mobilePictureUrl == _this.mobilePictureUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.linkType, _this.linkType) || other.linkType == _this.linkType)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.seName, _this.seName) || other.seName == _this.seName)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Slide;
  return Object.hash(runtimeType,_this.id,_this.pictureUrl,_this.mobilePictureUrl,_this.title,_this.linkType,_this.entityId,_this.seName,_this.url);
}

@override
String toString() {
  final _this = this as Slide;
  return 'Slide(id: ${_this.id}, pictureUrl: ${_this.pictureUrl}, mobilePictureUrl: ${_this.mobilePictureUrl}, title: ${_this.title}, linkType: ${_this.linkType}, entityId: ${_this.entityId}, seName: ${_this.seName}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $SlideCopyWith<$Res>  {
  factory $SlideCopyWith(Slide value, $Res Function(Slide) _then) = _$SlideCopyWithImpl;
@useResult
$Res call({
 int id, String? pictureUrl, String? mobilePictureUrl, String? title, String? linkType, int? entityId, String? seName, String? url
});




}
/// @nodoc
class _$SlideCopyWithImpl<$Res>
    implements $SlideCopyWith<$Res> {
  _$SlideCopyWithImpl(this._self, this._then);

  final Slide _self;
  final $Res Function(Slide) _then;

/// Create a copy of Slide
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pictureUrl = freezed,Object? mobilePictureUrl = freezed,Object? title = freezed,Object? linkType = freezed,Object? entityId = freezed,Object? seName = freezed,Object? url = freezed,}) {
  return _then(Slide(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,mobilePictureUrl: freezed == mobilePictureUrl ? _self.mobilePictureUrl : mobilePictureUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,linkType: freezed == linkType ? _self.linkType : linkType // ignore: cast_nullable_to_non_nullable
as String?,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int?,seName: freezed == seName ? _self.seName : seName // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Slide].
extension SlidePatterns on Slide {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Slide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Slide() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Slide value)  $default,){
final _that = this;
switch (_that) {
case _Slide():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Slide value)?  $default,){
final _that = this;
switch (_that) {
case _Slide() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? pictureUrl,  String? mobilePictureUrl,  String? title,  String? linkType,  int? entityId,  String? seName,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Slide() when $default != null:
return $default(_that.id,_that.pictureUrl,_that.mobilePictureUrl,_that.title,_that.linkType,_that.entityId,_that.seName,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? pictureUrl,  String? mobilePictureUrl,  String? title,  String? linkType,  int? entityId,  String? seName,  String? url)  $default,) {final _that = this;
switch (_that) {
case _Slide():
return $default(_that.id,_that.pictureUrl,_that.mobilePictureUrl,_that.title,_that.linkType,_that.entityId,_that.seName,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? pictureUrl,  String? mobilePictureUrl,  String? title,  String? linkType,  int? entityId,  String? seName,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _Slide() when $default != null:
return $default(_that.id,_that.pictureUrl,_that.mobilePictureUrl,_that.title,_that.linkType,_that.entityId,_that.seName,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Slide implements Slide {
  const _Slide({required this.id, this.pictureUrl, this.mobilePictureUrl, this.title, this.linkType, this.entityId, this.seName, this.url});
  factory _Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);

@override final  int id;
@override final  String? pictureUrl;
@override final  String? mobilePictureUrl;
@override final  String? title;
@override final  String? linkType;
@override final  int? entityId;
@override final  String? seName;
@override final  String? url;

/// Create a copy of Slide
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlideCopyWith<_Slide> get copyWith => __$SlideCopyWithImpl<_Slide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlideToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Slide&&(identical(other.id, id) || other.id == id)&&(identical(other.pictureUrl, pictureUrl) || other.pictureUrl == pictureUrl)&&(identical(other.mobilePictureUrl, mobilePictureUrl) || other.mobilePictureUrl == mobilePictureUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.linkType, linkType) || other.linkType == linkType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.seName, seName) || other.seName == seName)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,pictureUrl,mobilePictureUrl,title,linkType,entityId,seName,url);
}

@override
String toString() {
    return 'Slide(id: $id, pictureUrl: $pictureUrl, mobilePictureUrl: $mobilePictureUrl, title: $title, linkType: $linkType, entityId: $entityId, seName: $seName, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SlideCopyWith<$Res> implements $SlideCopyWith<$Res> {
  factory _$SlideCopyWith(_Slide value, $Res Function(_Slide) _then) = __$SlideCopyWithImpl;
@override @useResult
$Res call({
 int id, String? pictureUrl, String? mobilePictureUrl, String? title, String? linkType, int? entityId, String? seName, String? url
});




}
/// @nodoc
class __$SlideCopyWithImpl<$Res>
    implements _$SlideCopyWith<$Res> {
  __$SlideCopyWithImpl(this._self, this._then);

  final _Slide _self;
  final $Res Function(_Slide) _then;

/// Create a copy of Slide
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pictureUrl = freezed,Object? mobilePictureUrl = freezed,Object? title = freezed,Object? linkType = freezed,Object? entityId = freezed,Object? seName = freezed,Object? url = freezed,}) {
  return _then(_Slide(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,mobilePictureUrl: freezed == mobilePictureUrl ? _self.mobilePictureUrl : mobilePictureUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,linkType: freezed == linkType ? _self.linkType : linkType // ignore: cast_nullable_to_non_nullable
as String?,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int?,seName: freezed == seName ? _self.seName : seName // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
