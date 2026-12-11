// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingSource {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingSource);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ListingSource()';
}


}

/// @nodoc
class $ListingSourceCopyWith<$Res>  {
$ListingSourceCopyWith(ListingSource _, $Res Function(ListingSource) __);
}


/// Adds pattern-matching-related methods to [ListingSource].
extension ListingSourcePatterns on ListingSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategorySource value)?  category,TResult Function( BrandSource value)?  brand,TResult Function( SearchSource value)?  search,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategorySource() when category != null:
return category(_that);case BrandSource() when brand != null:
return brand(_that);case SearchSource() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategorySource value)  category,required TResult Function( BrandSource value)  brand,required TResult Function( SearchSource value)  search,}){
final _that = this;
switch (_that) {
case CategorySource():
return category(_that);case BrandSource():
return brand(_that);case SearchSource():
return search(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategorySource value)?  category,TResult? Function( BrandSource value)?  brand,TResult? Function( SearchSource value)?  search,}){
final _that = this;
switch (_that) {
case CategorySource() when category != null:
return category(_that);case BrandSource() when brand != null:
return brand(_that);case SearchSource() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String slug)?  category,TResult Function( int id)?  brand,TResult Function( String words)?  search,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategorySource() when category != null:
return category(_that.slug);case BrandSource() when brand != null:
return brand(_that.id);case SearchSource() when search != null:
return search(_that.words);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String slug)  category,required TResult Function( int id)  brand,required TResult Function( String words)  search,}) {final _that = this;
switch (_that) {
case CategorySource():
return category(_that.slug);case BrandSource():
return brand(_that.id);case SearchSource():
return search(_that.words);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String slug)?  category,TResult? Function( int id)?  brand,TResult? Function( String words)?  search,}) {final _that = this;
switch (_that) {
case CategorySource() when category != null:
return category(_that.slug);case BrandSource() when brand != null:
return brand(_that.id);case SearchSource() when search != null:
return search(_that.words);case _:
  return null;

}
}

}

/// @nodoc


class CategorySource implements ListingSource {
  const CategorySource(this.slug);
  

 final  String slug;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySourceCopyWith<CategorySource> get copyWith => _$CategorySourceCopyWithImpl<CategorySource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySource&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'ListingSource.category(slug: $slug)';
}


}

/// @nodoc
abstract mixin class $CategorySourceCopyWith<$Res> implements $ListingSourceCopyWith<$Res> {
  factory $CategorySourceCopyWith(CategorySource value, $Res Function(CategorySource) _then) = _$CategorySourceCopyWithImpl;
@useResult
$Res call({
 String slug
});




}
/// @nodoc
class _$CategorySourceCopyWithImpl<$Res>
    implements $CategorySourceCopyWith<$Res> {
  _$CategorySourceCopyWithImpl(this._self, this._then);

  final CategorySource _self;
  final $Res Function(CategorySource) _then;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slug = null,}) {
  return _then(CategorySource(
null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BrandSource implements ListingSource {
  const BrandSource(this.id);
  

 final  int id;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandSourceCopyWith<BrandSource> get copyWith => _$BrandSourceCopyWithImpl<BrandSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandSource&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'ListingSource.brand(id: $id)';
}


}

/// @nodoc
abstract mixin class $BrandSourceCopyWith<$Res> implements $ListingSourceCopyWith<$Res> {
  factory $BrandSourceCopyWith(BrandSource value, $Res Function(BrandSource) _then) = _$BrandSourceCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$BrandSourceCopyWithImpl<$Res>
    implements $BrandSourceCopyWith<$Res> {
  _$BrandSourceCopyWithImpl(this._self, this._then);

  final BrandSource _self;
  final $Res Function(BrandSource) _then;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(BrandSource(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchSource implements ListingSource {
  const SearchSource(this.words);
  

 final  String words;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchSourceCopyWith<SearchSource> get copyWith => _$SearchSourceCopyWithImpl<SearchSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchSource&&(identical(other.words, words) || other.words == words));
}


@override
int get hashCode {
    return Object.hash(runtimeType,words);
}

@override
String toString() {
    return 'ListingSource.search(words: $words)';
}


}

/// @nodoc
abstract mixin class $SearchSourceCopyWith<$Res> implements $ListingSourceCopyWith<$Res> {
  factory $SearchSourceCopyWith(SearchSource value, $Res Function(SearchSource) _then) = _$SearchSourceCopyWithImpl;
@useResult
$Res call({
 String words
});




}
/// @nodoc
class _$SearchSourceCopyWithImpl<$Res>
    implements $SearchSourceCopyWith<$Res> {
  _$SearchSourceCopyWithImpl(this._self, this._then);

  final SearchSource _self;
  final $Res Function(SearchSource) _then;

/// Create a copy of ListingSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? words = null,}) {
  return _then(SearchSource(
null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ListingQuery {

 ProductSort get sort; int? get priceMin; int? get priceMax; Set<int> get brandIds;/// `key:value` pairs.
 Set<String> get attributes;
/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingQueryCopyWith<ListingQuery> get copyWith => _$ListingQueryCopyWithImpl<ListingQuery>(this as ListingQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ListingQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingQuery&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.priceMin, _this.priceMin) || other.priceMin == _this.priceMin)&&(identical(other.priceMax, _this.priceMax) || other.priceMax == _this.priceMax)&&const DeepCollectionEquality().equals(other.brandIds, _this.brandIds)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes));
}


@override
int get hashCode {
  final _this = this as ListingQuery;
  return Object.hash(runtimeType,_this.sort,_this.priceMin,_this.priceMax,const DeepCollectionEquality().hash(_this.brandIds),const DeepCollectionEquality().hash(_this.attributes));
}

@override
String toString() {
  final _this = this as ListingQuery;
  return 'ListingQuery(sort: ${_this.sort}, priceMin: ${_this.priceMin}, priceMax: ${_this.priceMax}, brandIds: ${_this.brandIds}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $ListingQueryCopyWith<$Res>  {
  factory $ListingQueryCopyWith(ListingQuery value, $Res Function(ListingQuery) _then) = _$ListingQueryCopyWithImpl;
@useResult
$Res call({
 ProductSort sort, int? priceMin, int? priceMax, Set<int> brandIds, Set<String> attributes
});




}
/// @nodoc
class _$ListingQueryCopyWithImpl<$Res>
    implements $ListingQueryCopyWith<$Res> {
  _$ListingQueryCopyWithImpl(this._self, this._then);

  final ListingQuery _self;
  final $Res Function(ListingQuery) _then;

/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sort = null,Object? priceMin = freezed,Object? priceMax = freezed,Object? brandIds = null,Object? attributes = null,}) {
  return _then(ListingQuery(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,priceMin: freezed == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as int?,priceMax: freezed == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as int?,brandIds: null == brandIds ? _self.brandIds : brandIds // ignore: cast_nullable_to_non_nullable
as Set<int>,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingQuery].
extension ListingQueryPatterns on ListingQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingQuery value)  $default,){
final _that = this;
switch (_that) {
case _ListingQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductSort sort,  int? priceMin,  int? priceMax,  Set<int> brandIds,  Set<String> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
return $default(_that.sort,_that.priceMin,_that.priceMax,_that.brandIds,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductSort sort,  int? priceMin,  int? priceMax,  Set<int> brandIds,  Set<String> attributes)  $default,) {final _that = this;
switch (_that) {
case _ListingQuery():
return $default(_that.sort,_that.priceMin,_that.priceMax,_that.brandIds,_that.attributes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductSort sort,  int? priceMin,  int? priceMax,  Set<int> brandIds,  Set<String> attributes)?  $default,) {final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
return $default(_that.sort,_that.priceMin,_that.priceMax,_that.brandIds,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc


class _ListingQuery extends ListingQuery {
  const _ListingQuery({this.sort = ProductSort.recommended, this.priceMin, this.priceMax,  Set<int> brandIds = const <int>{},  Set<String> attributes = const <String>{}}): _brandIds = brandIds,_attributes = attributes,super._();
  

@override@JsonKey() final  ProductSort sort;
@override final  int? priceMin;
@override final  int? priceMax;
 final  Set<int> _brandIds;
@override@JsonKey() Set<int> get brandIds {
  if (_brandIds is EqualUnmodifiableSetView) return _brandIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_brandIds);
}

/// `key:value` pairs.
 final  Set<String> _attributes;
/// `key:value` pairs.
@override@JsonKey() Set<String> get attributes {
  if (_attributes is EqualUnmodifiableSetView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_attributes);
}


/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingQueryCopyWith<_ListingQuery> get copyWith => __$ListingQueryCopyWithImpl<_ListingQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingQuery&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.priceMin, priceMin) || other.priceMin == priceMin)&&(identical(other.priceMax, priceMax) || other.priceMax == priceMax)&&const DeepCollectionEquality().equals(other.brandIds, _brandIds)&&const DeepCollectionEquality().equals(other.attributes, _attributes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sort,priceMin,priceMax,const DeepCollectionEquality().hash(_brandIds),const DeepCollectionEquality().hash(_attributes));
}

@override
String toString() {
    return 'ListingQuery(sort: $sort, priceMin: $priceMin, priceMax: $priceMax, brandIds: $brandIds, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$ListingQueryCopyWith<$Res> implements $ListingQueryCopyWith<$Res> {
  factory _$ListingQueryCopyWith(_ListingQuery value, $Res Function(_ListingQuery) _then) = __$ListingQueryCopyWithImpl;
@override @useResult
$Res call({
 ProductSort sort, int? priceMin, int? priceMax, Set<int> brandIds, Set<String> attributes
});




}
/// @nodoc
class __$ListingQueryCopyWithImpl<$Res>
    implements _$ListingQueryCopyWith<$Res> {
  __$ListingQueryCopyWithImpl(this._self, this._then);

  final _ListingQuery _self;
  final $Res Function(_ListingQuery) _then;

/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sort = null,Object? priceMin = freezed,Object? priceMax = freezed,Object? brandIds = null,Object? attributes = null,}) {
  return _then(_ListingQuery(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,priceMin: freezed == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as int?,priceMax: freezed == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as int?,brandIds: null == brandIds ? _self._brandIds : brandIds // ignore: cast_nullable_to_non_nullable
as Set<int>,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
