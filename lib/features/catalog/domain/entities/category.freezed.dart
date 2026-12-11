// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Category {

 int get categoryId; String get name; String get slug; String? get imageUrl; bool get showOnHomepage; List<Category> get children;
/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCopyWith<Category> get copyWith => _$CategoryCopyWithImpl<Category>(this as Category, _$identity);

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Category;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Category&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.showOnHomepage, _this.showOnHomepage) || other.showOnHomepage == _this.showOnHomepage)&&const DeepCollectionEquality().equals(other.children, _this.children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Category;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.slug,_this.imageUrl,_this.showOnHomepage,const DeepCollectionEquality().hash(_this.children));
}

@override
String toString() {
  final _this = this as Category;
  return 'Category(categoryId: ${_this.categoryId}, name: ${_this.name}, slug: ${_this.slug}, imageUrl: ${_this.imageUrl}, showOnHomepage: ${_this.showOnHomepage}, children: ${_this.children})';
}


}

/// @nodoc
abstract mixin class $CategoryCopyWith<$Res>  {
  factory $CategoryCopyWith(Category value, $Res Function(Category) _then) = _$CategoryCopyWithImpl;
@useResult
$Res call({
 int categoryId, String name, String slug, String? imageUrl, bool showOnHomepage, List<Category> children
});




}
/// @nodoc
class _$CategoryCopyWithImpl<$Res>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._self, this._then);

  final Category _self;
  final $Res Function(Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,Object? imageUrl = freezed,Object? showOnHomepage = null,Object? children = null,}) {
  return _then(Category(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,showOnHomepage: null == showOnHomepage ? _self.showOnHomepage : showOnHomepage // ignore: cast_nullable_to_non_nullable
as bool,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}

}


/// Adds pattern-matching-related methods to [Category].
extension CategoryPatterns on Category {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Category value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Category() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Category value)  $default,){
final _that = this;
switch (_that) {
case _Category():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Category value)?  $default,){
final _that = this;
switch (_that) {
case _Category() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug,  String? imageUrl,  bool showOnHomepage,  List<Category> children)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug,_that.imageUrl,_that.showOnHomepage,_that.children);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug,  String? imageUrl,  bool showOnHomepage,  List<Category> children)  $default,) {final _that = this;
switch (_that) {
case _Category():
return $default(_that.categoryId,_that.name,_that.slug,_that.imageUrl,_that.showOnHomepage,_that.children);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int categoryId,  String name,  String slug,  String? imageUrl,  bool showOnHomepage,  List<Category> children)?  $default,) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug,_that.imageUrl,_that.showOnHomepage,_that.children);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Category implements Category {
  const _Category({required this.categoryId, required this.name, required this.slug, this.imageUrl, this.showOnHomepage = false,  List<Category> children = const <Category>[]}): _children = children;
  factory _Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

@override final  int categoryId;
@override final  String name;
@override final  String slug;
@override final  String? imageUrl;
@override@JsonKey() final  bool showOnHomepage;
 final  List<Category> _children;
@override@JsonKey() List<Category> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCopyWith<_Category> get copyWith => __$CategoryCopyWithImpl<_Category>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Category&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.showOnHomepage, showOnHomepage) || other.showOnHomepage == showOnHomepage)&&const DeepCollectionEquality().equals(other.children, _children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,slug,imageUrl,showOnHomepage,const DeepCollectionEquality().hash(_children));
}

@override
String toString() {
    return 'Category(categoryId: $categoryId, name: $name, slug: $slug, imageUrl: $imageUrl, showOnHomepage: $showOnHomepage, children: $children)';
}


}

/// @nodoc
abstract mixin class _$CategoryCopyWith<$Res> implements $CategoryCopyWith<$Res> {
  factory _$CategoryCopyWith(_Category value, $Res Function(_Category) _then) = __$CategoryCopyWithImpl;
@override @useResult
$Res call({
 int categoryId, String name, String slug, String? imageUrl, bool showOnHomepage, List<Category> children
});




}
/// @nodoc
class __$CategoryCopyWithImpl<$Res>
    implements _$CategoryCopyWith<$Res> {
  __$CategoryCopyWithImpl(this._self, this._then);

  final _Category _self;
  final $Res Function(_Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,Object? imageUrl = freezed,Object? showOnHomepage = null,Object? children = null,}) {
  return _then(_Category(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,showOnHomepage: null == showOnHomepage ? _self.showOnHomepage : showOnHomepage // ignore: cast_nullable_to_non_nullable
as bool,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}


}


/// @nodoc
mixin _$CategoryLink {

 int get categoryId; String get name; String get slug;
/// Create a copy of CategoryLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryLinkCopyWith<CategoryLink> get copyWith => _$CategoryLinkCopyWithImpl<CategoryLink>(this as CategoryLink, _$identity);

  /// Serializes this CategoryLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryLink&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryLink;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.slug);
}

@override
String toString() {
  final _this = this as CategoryLink;
  return 'CategoryLink(categoryId: ${_this.categoryId}, name: ${_this.name}, slug: ${_this.slug})';
}


}

/// @nodoc
abstract mixin class $CategoryLinkCopyWith<$Res>  {
  factory $CategoryLinkCopyWith(CategoryLink value, $Res Function(CategoryLink) _then) = _$CategoryLinkCopyWithImpl;
@useResult
$Res call({
 int categoryId, String name, String slug
});




}
/// @nodoc
class _$CategoryLinkCopyWithImpl<$Res>
    implements $CategoryLinkCopyWith<$Res> {
  _$CategoryLinkCopyWithImpl(this._self, this._then);

  final CategoryLink _self;
  final $Res Function(CategoryLink) _then;

/// Create a copy of CategoryLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,}) {
  return _then(CategoryLink(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryLink].
extension CategoryLinkPatterns on CategoryLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryLink value)  $default,){
final _that = this;
switch (_that) {
case _CategoryLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryLink value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryLink() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug)  $default,) {final _that = this;
switch (_that) {
case _CategoryLink():
return $default(_that.categoryId,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int categoryId,  String name,  String slug)?  $default,) {final _that = this;
switch (_that) {
case _CategoryLink() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryLink implements CategoryLink {
  const _CategoryLink({required this.categoryId, required this.name, required this.slug});
  factory _CategoryLink.fromJson(Map<String, dynamic> json) => _$CategoryLinkFromJson(json);

@override final  int categoryId;
@override final  String name;
@override final  String slug;

/// Create a copy of CategoryLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryLinkCopyWith<_CategoryLink> get copyWith => __$CategoryLinkCopyWithImpl<_CategoryLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryLinkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryLink&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,slug);
}

@override
String toString() {
    return 'CategoryLink(categoryId: $categoryId, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$CategoryLinkCopyWith<$Res> implements $CategoryLinkCopyWith<$Res> {
  factory _$CategoryLinkCopyWith(_CategoryLink value, $Res Function(_CategoryLink) _then) = __$CategoryLinkCopyWithImpl;
@override @useResult
$Res call({
 int categoryId, String name, String slug
});




}
/// @nodoc
class __$CategoryLinkCopyWithImpl<$Res>
    implements _$CategoryLinkCopyWith<$Res> {
  __$CategoryLinkCopyWithImpl(this._self, this._then);

  final _CategoryLink _self;
  final $Res Function(_CategoryLink) _then;

/// Create a copy of CategoryLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,}) {
  return _then(_CategoryLink(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CategoryDetails {

 int get categoryId; String get name; String get slug; String? get description; List<CategoryLink> get breadcrumb; List<Category> get subcategories;
/// Create a copy of CategoryDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDetailsCopyWith<CategoryDetails> get copyWith => _$CategoryDetailsCopyWithImpl<CategoryDetails>(this as CategoryDetails, _$identity);

  /// Serializes this CategoryDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDetails&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.breadcrumb, _this.breadcrumb)&&const DeepCollectionEquality().equals(other.subcategories, _this.subcategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryDetails;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.slug,_this.description,const DeepCollectionEquality().hash(_this.breadcrumb),const DeepCollectionEquality().hash(_this.subcategories));
}

@override
String toString() {
  final _this = this as CategoryDetails;
  return 'CategoryDetails(categoryId: ${_this.categoryId}, name: ${_this.name}, slug: ${_this.slug}, description: ${_this.description}, breadcrumb: ${_this.breadcrumb}, subcategories: ${_this.subcategories})';
}


}

/// @nodoc
abstract mixin class $CategoryDetailsCopyWith<$Res>  {
  factory $CategoryDetailsCopyWith(CategoryDetails value, $Res Function(CategoryDetails) _then) = _$CategoryDetailsCopyWithImpl;
@useResult
$Res call({
 int categoryId, String name, String slug, String? description, List<CategoryLink> breadcrumb, List<Category> subcategories
});




}
/// @nodoc
class _$CategoryDetailsCopyWithImpl<$Res>
    implements $CategoryDetailsCopyWith<$Res> {
  _$CategoryDetailsCopyWithImpl(this._self, this._then);

  final CategoryDetails _self;
  final $Res Function(CategoryDetails) _then;

/// Create a copy of CategoryDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? breadcrumb = null,Object? subcategories = null,}) {
  return _then(CategoryDetails(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,breadcrumb: null == breadcrumb ? _self.breadcrumb : breadcrumb // ignore: cast_nullable_to_non_nullable
as List<CategoryLink>,subcategories: null == subcategories ? _self.subcategories : subcategories // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryDetails].
extension CategoryDetailsPatterns on CategoryDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryDetails value)  $default,){
final _that = this;
switch (_that) {
case _CategoryDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryDetails value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug,  String? description,  List<CategoryLink> breadcrumb,  List<Category> subcategories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDetails() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug,_that.description,_that.breadcrumb,_that.subcategories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int categoryId,  String name,  String slug,  String? description,  List<CategoryLink> breadcrumb,  List<Category> subcategories)  $default,) {final _that = this;
switch (_that) {
case _CategoryDetails():
return $default(_that.categoryId,_that.name,_that.slug,_that.description,_that.breadcrumb,_that.subcategories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int categoryId,  String name,  String slug,  String? description,  List<CategoryLink> breadcrumb,  List<Category> subcategories)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDetails() when $default != null:
return $default(_that.categoryId,_that.name,_that.slug,_that.description,_that.breadcrumb,_that.subcategories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryDetails implements CategoryDetails {
  const _CategoryDetails({required this.categoryId, required this.name, required this.slug, this.description,  List<CategoryLink> breadcrumb = const <CategoryLink>[],  List<Category> subcategories = const <Category>[]}): _breadcrumb = breadcrumb,_subcategories = subcategories;
  factory _CategoryDetails.fromJson(Map<String, dynamic> json) => _$CategoryDetailsFromJson(json);

@override final  int categoryId;
@override final  String name;
@override final  String slug;
@override final  String? description;
 final  List<CategoryLink> _breadcrumb;
@override@JsonKey() List<CategoryLink> get breadcrumb {
  if (_breadcrumb is EqualUnmodifiableListView) return _breadcrumb;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breadcrumb);
}

 final  List<Category> _subcategories;
@override@JsonKey() List<Category> get subcategories {
  if (_subcategories is EqualUnmodifiableListView) return _subcategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subcategories);
}


/// Create a copy of CategoryDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryDetailsCopyWith<_CategoryDetails> get copyWith => __$CategoryDetailsCopyWithImpl<_CategoryDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDetails&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.breadcrumb, _breadcrumb)&&const DeepCollectionEquality().equals(other.subcategories, _subcategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,slug,description,const DeepCollectionEquality().hash(_breadcrumb),const DeepCollectionEquality().hash(_subcategories));
}

@override
String toString() {
    return 'CategoryDetails(categoryId: $categoryId, name: $name, slug: $slug, description: $description, breadcrumb: $breadcrumb, subcategories: $subcategories)';
}


}

/// @nodoc
abstract mixin class _$CategoryDetailsCopyWith<$Res> implements $CategoryDetailsCopyWith<$Res> {
  factory _$CategoryDetailsCopyWith(_CategoryDetails value, $Res Function(_CategoryDetails) _then) = __$CategoryDetailsCopyWithImpl;
@override @useResult
$Res call({
 int categoryId, String name, String slug, String? description, List<CategoryLink> breadcrumb, List<Category> subcategories
});




}
/// @nodoc
class __$CategoryDetailsCopyWithImpl<$Res>
    implements _$CategoryDetailsCopyWith<$Res> {
  __$CategoryDetailsCopyWithImpl(this._self, this._then);

  final _CategoryDetails _self;
  final $Res Function(_CategoryDetails) _then;

/// Create a copy of CategoryDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? breadcrumb = null,Object? subcategories = null,}) {
  return _then(_CategoryDetails(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,breadcrumb: null == breadcrumb ? _self._breadcrumb : breadcrumb // ignore: cast_nullable_to_non_nullable
as List<CategoryLink>,subcategories: null == subcategories ? _self._subcategories : subcategories // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}


}

// dart format on
