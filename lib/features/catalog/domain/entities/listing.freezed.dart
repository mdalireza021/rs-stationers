// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Listing {

 String? get name; List<CategoryLink> get breadcrumb; List<Category> get subCategories; ProductPage get products; ListingFilters? get filters;
/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingCopyWith<Listing> get copyWith => _$ListingCopyWithImpl<Listing>(this as Listing, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Listing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Listing&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.breadcrumb, _this.breadcrumb)&&const DeepCollectionEquality().equals(other.subCategories, _this.subCategories)&&(identical(other.products, _this.products) || other.products == _this.products)&&(identical(other.filters, _this.filters) || other.filters == _this.filters));
}


@override
int get hashCode {
  final _this = this as Listing;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.breadcrumb),const DeepCollectionEquality().hash(_this.subCategories),_this.products,_this.filters);
}

@override
String toString() {
  final _this = this as Listing;
  return 'Listing(name: ${_this.name}, breadcrumb: ${_this.breadcrumb}, subCategories: ${_this.subCategories}, products: ${_this.products}, filters: ${_this.filters})';
}


}

/// @nodoc
abstract mixin class $ListingCopyWith<$Res>  {
  factory $ListingCopyWith(Listing value, $Res Function(Listing) _then) = _$ListingCopyWithImpl;
@useResult
$Res call({
 String? name, List<CategoryLink> breadcrumb, List<Category> subCategories, ProductPage products, ListingFilters? filters
});


$ProductPageCopyWith<$Res> get products;$ListingFiltersCopyWith<$Res>? get filters;

}
/// @nodoc
class _$ListingCopyWithImpl<$Res>
    implements $ListingCopyWith<$Res> {
  _$ListingCopyWithImpl(this._self, this._then);

  final Listing _self;
  final $Res Function(Listing) _then;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? breadcrumb = null,Object? subCategories = null,Object? products = null,Object? filters = freezed,}) {
  return _then(Listing(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,breadcrumb: null == breadcrumb ? _self.breadcrumb : breadcrumb // ignore: cast_nullable_to_non_nullable
as List<CategoryLink>,subCategories: null == subCategories ? _self.subCategories : subCategories // ignore: cast_nullable_to_non_nullable
as List<Category>,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as ProductPage,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as ListingFilters?,
  ));
}
/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductPageCopyWith<$Res> get products {
  
  return $ProductPageCopyWith<$Res>(_self.products, (value) {
    return _then(_self.copyWith(products: value));
  });
}/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<$Res>? get filters {
    if (_self.filters == null) {
    return null;
  }

  return $ListingFiltersCopyWith<$Res>(_self.filters!, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [Listing].
extension ListingPatterns on Listing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Listing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Listing() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Listing value)  $default,){
final _that = this;
switch (_that) {
case _Listing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Listing value)?  $default,){
final _that = this;
switch (_that) {
case _Listing() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  List<CategoryLink> breadcrumb,  List<Category> subCategories,  ProductPage products,  ListingFilters? filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Listing() when $default != null:
return $default(_that.name,_that.breadcrumb,_that.subCategories,_that.products,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  List<CategoryLink> breadcrumb,  List<Category> subCategories,  ProductPage products,  ListingFilters? filters)  $default,) {final _that = this;
switch (_that) {
case _Listing():
return $default(_that.name,_that.breadcrumb,_that.subCategories,_that.products,_that.filters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  List<CategoryLink> breadcrumb,  List<Category> subCategories,  ProductPage products,  ListingFilters? filters)?  $default,) {final _that = this;
switch (_that) {
case _Listing() when $default != null:
return $default(_that.name,_that.breadcrumb,_that.subCategories,_that.products,_that.filters);case _:
  return null;

}
}

}

/// @nodoc


class _Listing implements Listing {
  const _Listing({this.name,  List<CategoryLink> breadcrumb = const <CategoryLink>[],  List<Category> subCategories = const <Category>[], required this.products, this.filters}): _breadcrumb = breadcrumb,_subCategories = subCategories;
  

@override final  String? name;
 final  List<CategoryLink> _breadcrumb;
@override@JsonKey() List<CategoryLink> get breadcrumb {
  if (_breadcrumb is EqualUnmodifiableListView) return _breadcrumb;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breadcrumb);
}

 final  List<Category> _subCategories;
@override@JsonKey() List<Category> get subCategories {
  if (_subCategories is EqualUnmodifiableListView) return _subCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subCategories);
}

@override final  ProductPage products;
@override final  ListingFilters? filters;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingCopyWith<_Listing> get copyWith => __$ListingCopyWithImpl<_Listing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Listing&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.breadcrumb, _breadcrumb)&&const DeepCollectionEquality().equals(other.subCategories, _subCategories)&&(identical(other.products, products) || other.products == products)&&(identical(other.filters, filters) || other.filters == filters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_breadcrumb),const DeepCollectionEquality().hash(_subCategories),products,filters);
}

@override
String toString() {
    return 'Listing(name: $name, breadcrumb: $breadcrumb, subCategories: $subCategories, products: $products, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$ListingCopyWith<$Res> implements $ListingCopyWith<$Res> {
  factory _$ListingCopyWith(_Listing value, $Res Function(_Listing) _then) = __$ListingCopyWithImpl;
@override @useResult
$Res call({
 String? name, List<CategoryLink> breadcrumb, List<Category> subCategories, ProductPage products, ListingFilters? filters
});


@override $ProductPageCopyWith<$Res> get products;@override $ListingFiltersCopyWith<$Res>? get filters;

}
/// @nodoc
class __$ListingCopyWithImpl<$Res>
    implements _$ListingCopyWith<$Res> {
  __$ListingCopyWithImpl(this._self, this._then);

  final _Listing _self;
  final $Res Function(_Listing) _then;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? breadcrumb = null,Object? subCategories = null,Object? products = null,Object? filters = freezed,}) {
  return _then(_Listing(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,breadcrumb: null == breadcrumb ? _self._breadcrumb : breadcrumb // ignore: cast_nullable_to_non_nullable
as List<CategoryLink>,subCategories: null == subCategories ? _self._subCategories : subCategories // ignore: cast_nullable_to_non_nullable
as List<Category>,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as ProductPage,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as ListingFilters?,
  ));
}

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductPageCopyWith<$Res> get products {
  
  return $ProductPageCopyWith<$Res>(_self.products, (value) {
    return _then(_self.copyWith(products: value));
  });
}/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<$Res>? get filters {
    if (_self.filters == null) {
    return null;
  }

  return $ListingFiltersCopyWith<$Res>(_self.filters!, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// @nodoc
mixin _$ProductPage {

 List<ProductSummary> get items; int get pageNumber; int get totalCount; int get totalPages;
/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductPageCopyWith<ProductPage> get copyWith => _$ProductPageCopyWithImpl<ProductPage>(this as ProductPage, _$identity);

  /// Serializes this ProductPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.pageNumber, _this.pageNumber) || other.pageNumber == _this.pageNumber)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.pageNumber,_this.totalCount,_this.totalPages);
}

@override
String toString() {
  final _this = this as ProductPage;
  return 'ProductPage(items: ${_this.items}, pageNumber: ${_this.pageNumber}, totalCount: ${_this.totalCount}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $ProductPageCopyWith<$Res>  {
  factory $ProductPageCopyWith(ProductPage value, $Res Function(ProductPage) _then) = _$ProductPageCopyWithImpl;
@useResult
$Res call({
 List<ProductSummary> items, int pageNumber, int totalCount, int totalPages
});




}
/// @nodoc
class _$ProductPageCopyWithImpl<$Res>
    implements $ProductPageCopyWith<$Res> {
  _$ProductPageCopyWithImpl(this._self, this._then);

  final ProductPage _self;
  final $Res Function(ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? pageNumber = null,Object? totalCount = null,Object? totalPages = null,}) {
  return _then(ProductPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductPage].
extension ProductPagePatterns on ProductPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductPage value)  $default,){
final _that = this;
switch (_that) {
case _ProductPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductPage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductSummary> items,  int pageNumber,  int totalCount,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.pageNumber,_that.totalCount,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductSummary> items,  int pageNumber,  int totalCount,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _ProductPage():
return $default(_that.items,_that.pageNumber,_that.totalCount,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductSummary> items,  int pageNumber,  int totalCount,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.pageNumber,_that.totalCount,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductPage implements ProductPage {
  const _ProductPage({ List<ProductSummary> items = const <ProductSummary>[], this.pageNumber = 1, this.totalCount = 0, this.totalPages = 0}): _items = items;
  factory _ProductPage.fromJson(Map<String, dynamic> json) => _$ProductPageFromJson(json);

 final  List<ProductSummary> _items;
@override@JsonKey() List<ProductSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int pageNumber;
@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int totalPages;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductPageCopyWith<_ProductPage> get copyWith => __$ProductPageCopyWithImpl<_ProductPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.pageNumber, pageNumber) || other.pageNumber == pageNumber)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),pageNumber,totalCount,totalPages);
}

@override
String toString() {
    return 'ProductPage(items: $items, pageNumber: $pageNumber, totalCount: $totalCount, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$ProductPageCopyWith<$Res> implements $ProductPageCopyWith<$Res> {
  factory _$ProductPageCopyWith(_ProductPage value, $Res Function(_ProductPage) _then) = __$ProductPageCopyWithImpl;
@override @useResult
$Res call({
 List<ProductSummary> items, int pageNumber, int totalCount, int totalPages
});




}
/// @nodoc
class __$ProductPageCopyWithImpl<$Res>
    implements _$ProductPageCopyWith<$Res> {
  __$ProductPageCopyWithImpl(this._self, this._then);

  final _ProductPage _self;
  final $Res Function(_ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? pageNumber = null,Object? totalCount = null,Object? totalPages = null,}) {
  return _then(_ProductPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>,pageNumber: null == pageNumber ? _self.pageNumber : pageNumber // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ListingFilters {

 PriceRange? get priceRange; List<FilterBrand> get brands; List<FilterAttribute> get attributes;
/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingFiltersCopyWith<ListingFilters> get copyWith => _$ListingFiltersCopyWithImpl<ListingFilters>(this as ListingFilters, _$identity);

  /// Serializes this ListingFilters to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingFilters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingFilters&&(identical(other.priceRange, _this.priceRange) || other.priceRange == _this.priceRange)&&const DeepCollectionEquality().equals(other.brands, _this.brands)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingFilters;
  return Object.hash(runtimeType,_this.priceRange,const DeepCollectionEquality().hash(_this.brands),const DeepCollectionEquality().hash(_this.attributes));
}

@override
String toString() {
  final _this = this as ListingFilters;
  return 'ListingFilters(priceRange: ${_this.priceRange}, brands: ${_this.brands}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $ListingFiltersCopyWith<$Res>  {
  factory $ListingFiltersCopyWith(ListingFilters value, $Res Function(ListingFilters) _then) = _$ListingFiltersCopyWithImpl;
@useResult
$Res call({
 PriceRange? priceRange, List<FilterBrand> brands, List<FilterAttribute> attributes
});


$PriceRangeCopyWith<$Res>? get priceRange;

}
/// @nodoc
class _$ListingFiltersCopyWithImpl<$Res>
    implements $ListingFiltersCopyWith<$Res> {
  _$ListingFiltersCopyWithImpl(this._self, this._then);

  final ListingFilters _self;
  final $Res Function(ListingFilters) _then;

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceRange = freezed,Object? brands = null,Object? attributes = null,}) {
  return _then(ListingFilters(
priceRange: freezed == priceRange ? _self.priceRange : priceRange // ignore: cast_nullable_to_non_nullable
as PriceRange?,brands: null == brands ? _self.brands : brands // ignore: cast_nullable_to_non_nullable
as List<FilterBrand>,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<FilterAttribute>,
  ));
}
/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceRangeCopyWith<$Res>? get priceRange {
    if (_self.priceRange == null) {
    return null;
  }

  return $PriceRangeCopyWith<$Res>(_self.priceRange!, (value) {
    return _then(_self.copyWith(priceRange: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingFilters].
extension ListingFiltersPatterns on ListingFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingFilters value)  $default,){
final _that = this;
switch (_that) {
case _ListingFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingFilters value)?  $default,){
final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PriceRange? priceRange,  List<FilterBrand> brands,  List<FilterAttribute> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
return $default(_that.priceRange,_that.brands,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PriceRange? priceRange,  List<FilterBrand> brands,  List<FilterAttribute> attributes)  $default,) {final _that = this;
switch (_that) {
case _ListingFilters():
return $default(_that.priceRange,_that.brands,_that.attributes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PriceRange? priceRange,  List<FilterBrand> brands,  List<FilterAttribute> attributes)?  $default,) {final _that = this;
switch (_that) {
case _ListingFilters() when $default != null:
return $default(_that.priceRange,_that.brands,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingFilters implements ListingFilters {
  const _ListingFilters({this.priceRange,  List<FilterBrand> brands = const <FilterBrand>[],  List<FilterAttribute> attributes = const <FilterAttribute>[]}): _brands = brands,_attributes = attributes;
  factory _ListingFilters.fromJson(Map<String, dynamic> json) => _$ListingFiltersFromJson(json);

@override final  PriceRange? priceRange;
 final  List<FilterBrand> _brands;
@override@JsonKey() List<FilterBrand> get brands {
  if (_brands is EqualUnmodifiableListView) return _brands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brands);
}

 final  List<FilterAttribute> _attributes;
@override@JsonKey() List<FilterAttribute> get attributes {
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributes);
}


/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingFiltersCopyWith<_ListingFilters> get copyWith => __$ListingFiltersCopyWithImpl<_ListingFilters>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingFiltersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingFilters&&(identical(other.priceRange, priceRange) || other.priceRange == priceRange)&&const DeepCollectionEquality().equals(other.brands, _brands)&&const DeepCollectionEquality().equals(other.attributes, _attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,priceRange,const DeepCollectionEquality().hash(_brands),const DeepCollectionEquality().hash(_attributes));
}

@override
String toString() {
    return 'ListingFilters(priceRange: $priceRange, brands: $brands, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$ListingFiltersCopyWith<$Res> implements $ListingFiltersCopyWith<$Res> {
  factory _$ListingFiltersCopyWith(_ListingFilters value, $Res Function(_ListingFilters) _then) = __$ListingFiltersCopyWithImpl;
@override @useResult
$Res call({
 PriceRange? priceRange, List<FilterBrand> brands, List<FilterAttribute> attributes
});


@override $PriceRangeCopyWith<$Res>? get priceRange;

}
/// @nodoc
class __$ListingFiltersCopyWithImpl<$Res>
    implements _$ListingFiltersCopyWith<$Res> {
  __$ListingFiltersCopyWithImpl(this._self, this._then);

  final _ListingFilters _self;
  final $Res Function(_ListingFilters) _then;

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceRange = freezed,Object? brands = null,Object? attributes = null,}) {
  return _then(_ListingFilters(
priceRange: freezed == priceRange ? _self.priceRange : priceRange // ignore: cast_nullable_to_non_nullable
as PriceRange?,brands: null == brands ? _self._brands : brands // ignore: cast_nullable_to_non_nullable
as List<FilterBrand>,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<FilterAttribute>,
  ));
}

/// Create a copy of ListingFilters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceRangeCopyWith<$Res>? get priceRange {
    if (_self.priceRange == null) {
    return null;
  }

  return $PriceRangeCopyWith<$Res>(_self.priceRange!, (value) {
    return _then(_self.copyWith(priceRange: value));
  });
}
}


/// @nodoc
mixin _$PriceRange {

 String get min; String get max;
/// Create a copy of PriceRange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceRangeCopyWith<PriceRange> get copyWith => _$PriceRangeCopyWithImpl<PriceRange>(this as PriceRange, _$identity);

  /// Serializes this PriceRange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PriceRange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceRange&&(identical(other.min, _this.min) || other.min == _this.min)&&(identical(other.max, _this.max) || other.max == _this.max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PriceRange;
  return Object.hash(runtimeType,_this.min,_this.max);
}

@override
String toString() {
  final _this = this as PriceRange;
  return 'PriceRange(min: ${_this.min}, max: ${_this.max})';
}


}

/// @nodoc
abstract mixin class $PriceRangeCopyWith<$Res>  {
  factory $PriceRangeCopyWith(PriceRange value, $Res Function(PriceRange) _then) = _$PriceRangeCopyWithImpl;
@useResult
$Res call({
 String min, String max
});




}
/// @nodoc
class _$PriceRangeCopyWithImpl<$Res>
    implements $PriceRangeCopyWith<$Res> {
  _$PriceRangeCopyWithImpl(this._self, this._then);

  final PriceRange _self;
  final $Res Function(PriceRange) _then;

/// Create a copy of PriceRange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? min = null,Object? max = null,}) {
  return _then(PriceRange(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as String,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceRange].
extension PriceRangePatterns on PriceRange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceRange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceRange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceRange value)  $default,){
final _that = this;
switch (_that) {
case _PriceRange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceRange value)?  $default,){
final _that = this;
switch (_that) {
case _PriceRange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String min,  String max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceRange() when $default != null:
return $default(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String min,  String max)  $default,) {final _that = this;
switch (_that) {
case _PriceRange():
return $default(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String min,  String max)?  $default,) {final _that = this;
switch (_that) {
case _PriceRange() when $default != null:
return $default(_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriceRange implements PriceRange {
  const _PriceRange({required this.min, required this.max});
  factory _PriceRange.fromJson(Map<String, dynamic> json) => _$PriceRangeFromJson(json);

@override final  String min;
@override final  String max;

/// Create a copy of PriceRange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceRangeCopyWith<_PriceRange> get copyWith => __$PriceRangeCopyWithImpl<_PriceRange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceRangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceRange&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,min,max);
}

@override
String toString() {
    return 'PriceRange(min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class _$PriceRangeCopyWith<$Res> implements $PriceRangeCopyWith<$Res> {
  factory _$PriceRangeCopyWith(_PriceRange value, $Res Function(_PriceRange) _then) = __$PriceRangeCopyWithImpl;
@override @useResult
$Res call({
 String min, String max
});




}
/// @nodoc
class __$PriceRangeCopyWithImpl<$Res>
    implements _$PriceRangeCopyWith<$Res> {
  __$PriceRangeCopyWithImpl(this._self, this._then);

  final _PriceRange _self;
  final $Res Function(_PriceRange) _then;

/// Create a copy of PriceRange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,}) {
  return _then(_PriceRange(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as String,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FilterBrand {

 int get brandId; String get name; int get count;
/// Create a copy of FilterBrand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterBrandCopyWith<FilterBrand> get copyWith => _$FilterBrandCopyWithImpl<FilterBrand>(this as FilterBrand, _$identity);

  /// Serializes this FilterBrand to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilterBrand;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterBrand&&(identical(other.brandId, _this.brandId) || other.brandId == _this.brandId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilterBrand;
  return Object.hash(runtimeType,_this.brandId,_this.name,_this.count);
}

@override
String toString() {
  final _this = this as FilterBrand;
  return 'FilterBrand(brandId: ${_this.brandId}, name: ${_this.name}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $FilterBrandCopyWith<$Res>  {
  factory $FilterBrandCopyWith(FilterBrand value, $Res Function(FilterBrand) _then) = _$FilterBrandCopyWithImpl;
@useResult
$Res call({
 int brandId, String name, int count
});




}
/// @nodoc
class _$FilterBrandCopyWithImpl<$Res>
    implements $FilterBrandCopyWith<$Res> {
  _$FilterBrandCopyWithImpl(this._self, this._then);

  final FilterBrand _self;
  final $Res Function(FilterBrand) _then;

/// Create a copy of FilterBrand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brandId = null,Object? name = null,Object? count = null,}) {
  return _then(FilterBrand(
brandId: null == brandId ? _self.brandId : brandId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterBrand].
extension FilterBrandPatterns on FilterBrand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterBrand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterBrand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterBrand value)  $default,){
final _that = this;
switch (_that) {
case _FilterBrand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterBrand value)?  $default,){
final _that = this;
switch (_that) {
case _FilterBrand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int brandId,  String name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterBrand() when $default != null:
return $default(_that.brandId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int brandId,  String name,  int count)  $default,) {final _that = this;
switch (_that) {
case _FilterBrand():
return $default(_that.brandId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int brandId,  String name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _FilterBrand() when $default != null:
return $default(_that.brandId,_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilterBrand implements FilterBrand {
  const _FilterBrand({required this.brandId, required this.name, this.count = 0});
  factory _FilterBrand.fromJson(Map<String, dynamic> json) => _$FilterBrandFromJson(json);

@override final  int brandId;
@override final  String name;
@override@JsonKey() final  int count;

/// Create a copy of FilterBrand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterBrandCopyWith<_FilterBrand> get copyWith => __$FilterBrandCopyWithImpl<_FilterBrand>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilterBrandToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterBrand&&(identical(other.brandId, brandId) || other.brandId == brandId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brandId,name,count);
}

@override
String toString() {
    return 'FilterBrand(brandId: $brandId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$FilterBrandCopyWith<$Res> implements $FilterBrandCopyWith<$Res> {
  factory _$FilterBrandCopyWith(_FilterBrand value, $Res Function(_FilterBrand) _then) = __$FilterBrandCopyWithImpl;
@override @useResult
$Res call({
 int brandId, String name, int count
});




}
/// @nodoc
class __$FilterBrandCopyWithImpl<$Res>
    implements _$FilterBrandCopyWith<$Res> {
  __$FilterBrandCopyWithImpl(this._self, this._then);

  final _FilterBrand _self;
  final $Res Function(_FilterBrand) _then;

/// Create a copy of FilterBrand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brandId = null,Object? name = null,Object? count = null,}) {
  return _then(_FilterBrand(
brandId: null == brandId ? _self.brandId : brandId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FilterAttribute {

 String get key; String get name; String? get unit; List<FilterValue> get values;
/// Create a copy of FilterAttribute
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterAttributeCopyWith<FilterAttribute> get copyWith => _$FilterAttributeCopyWithImpl<FilterAttribute>(this as FilterAttribute, _$identity);

  /// Serializes this FilterAttribute to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilterAttribute;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterAttribute&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilterAttribute;
  return Object.hash(runtimeType,_this.key,_this.name,_this.unit,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as FilterAttribute;
  return 'FilterAttribute(key: ${_this.key}, name: ${_this.name}, unit: ${_this.unit}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $FilterAttributeCopyWith<$Res>  {
  factory $FilterAttributeCopyWith(FilterAttribute value, $Res Function(FilterAttribute) _then) = _$FilterAttributeCopyWithImpl;
@useResult
$Res call({
 String key, String name, String? unit, List<FilterValue> values
});




}
/// @nodoc
class _$FilterAttributeCopyWithImpl<$Res>
    implements $FilterAttributeCopyWith<$Res> {
  _$FilterAttributeCopyWithImpl(this._self, this._then);

  final FilterAttribute _self;
  final $Res Function(FilterAttribute) _then;

/// Create a copy of FilterAttribute
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? unit = freezed,Object? values = null,}) {
  return _then(FilterAttribute(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<FilterValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterAttribute].
extension FilterAttributePatterns on FilterAttribute {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterAttribute value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterAttribute() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterAttribute value)  $default,){
final _that = this;
switch (_that) {
case _FilterAttribute():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterAttribute value)?  $default,){
final _that = this;
switch (_that) {
case _FilterAttribute() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name,  String? unit,  List<FilterValue> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterAttribute() when $default != null:
return $default(_that.key,_that.name,_that.unit,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name,  String? unit,  List<FilterValue> values)  $default,) {final _that = this;
switch (_that) {
case _FilterAttribute():
return $default(_that.key,_that.name,_that.unit,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name,  String? unit,  List<FilterValue> values)?  $default,) {final _that = this;
switch (_that) {
case _FilterAttribute() when $default != null:
return $default(_that.key,_that.name,_that.unit,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilterAttribute implements FilterAttribute {
  const _FilterAttribute({required this.key, required this.name, this.unit,  List<FilterValue> values = const <FilterValue>[]}): _values = values;
  factory _FilterAttribute.fromJson(Map<String, dynamic> json) => _$FilterAttributeFromJson(json);

@override final  String key;
@override final  String name;
@override final  String? unit;
 final  List<FilterValue> _values;
@override@JsonKey() List<FilterValue> get values {
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_values);
}


/// Create a copy of FilterAttribute
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterAttributeCopyWith<_FilterAttribute> get copyWith => __$FilterAttributeCopyWithImpl<_FilterAttribute>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilterAttributeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterAttribute&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,name,unit,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'FilterAttribute(key: $key, name: $name, unit: $unit, values: $values)';
}


}

/// @nodoc
abstract mixin class _$FilterAttributeCopyWith<$Res> implements $FilterAttributeCopyWith<$Res> {
  factory _$FilterAttributeCopyWith(_FilterAttribute value, $Res Function(_FilterAttribute) _then) = __$FilterAttributeCopyWithImpl;
@override @useResult
$Res call({
 String key, String name, String? unit, List<FilterValue> values
});




}
/// @nodoc
class __$FilterAttributeCopyWithImpl<$Res>
    implements _$FilterAttributeCopyWith<$Res> {
  __$FilterAttributeCopyWithImpl(this._self, this._then);

  final _FilterAttribute _self;
  final $Res Function(_FilterAttribute) _then;

/// Create a copy of FilterAttribute
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? unit = freezed,Object? values = null,}) {
  return _then(_FilterAttribute(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<FilterValue>,
  ));
}


}


/// @nodoc
mixin _$FilterValue {

 String get value; String get label; int get count;
/// Create a copy of FilterValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterValueCopyWith<FilterValue> get copyWith => _$FilterValueCopyWithImpl<FilterValue>(this as FilterValue, _$identity);

  /// Serializes this FilterValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilterValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterValue&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilterValue;
  return Object.hash(runtimeType,_this.value,_this.label,_this.count);
}

@override
String toString() {
  final _this = this as FilterValue;
  return 'FilterValue(value: ${_this.value}, label: ${_this.label}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $FilterValueCopyWith<$Res>  {
  factory $FilterValueCopyWith(FilterValue value, $Res Function(FilterValue) _then) = _$FilterValueCopyWithImpl;
@useResult
$Res call({
 String value, String label, int count
});




}
/// @nodoc
class _$FilterValueCopyWithImpl<$Res>
    implements $FilterValueCopyWith<$Res> {
  _$FilterValueCopyWithImpl(this._self, this._then);

  final FilterValue _self;
  final $Res Function(FilterValue) _then;

/// Create a copy of FilterValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? label = null,Object? count = null,}) {
  return _then(FilterValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterValue].
extension FilterValuePatterns on FilterValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterValue value)  $default,){
final _that = this;
switch (_that) {
case _FilterValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterValue value)?  $default,){
final _that = this;
switch (_that) {
case _FilterValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value,  String label,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterValue() when $default != null:
return $default(_that.value,_that.label,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value,  String label,  int count)  $default,) {final _that = this;
switch (_that) {
case _FilterValue():
return $default(_that.value,_that.label,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value,  String label,  int count)?  $default,) {final _that = this;
switch (_that) {
case _FilterValue() when $default != null:
return $default(_that.value,_that.label,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilterValue implements FilterValue {
  const _FilterValue({required this.value, required this.label, this.count = 0});
  factory _FilterValue.fromJson(Map<String, dynamic> json) => _$FilterValueFromJson(json);

@override final  String value;
@override final  String label;
@override@JsonKey() final  int count;

/// Create a copy of FilterValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterValueCopyWith<_FilterValue> get copyWith => __$FilterValueCopyWithImpl<_FilterValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilterValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterValue&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,label,count);
}

@override
String toString() {
    return 'FilterValue(value: $value, label: $label, count: $count)';
}


}

/// @nodoc
abstract mixin class _$FilterValueCopyWith<$Res> implements $FilterValueCopyWith<$Res> {
  factory _$FilterValueCopyWith(_FilterValue value, $Res Function(_FilterValue) _then) = __$FilterValueCopyWithImpl;
@override @useResult
$Res call({
 String value, String label, int count
});




}
/// @nodoc
class __$FilterValueCopyWithImpl<$Res>
    implements _$FilterValueCopyWith<$Res> {
  __$FilterValueCopyWithImpl(this._self, this._then);

  final _FilterValue _self;
  final $Res Function(_FilterValue) _then;

/// Create a copy of FilterValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? label = null,Object? count = null,}) {
  return _then(_FilterValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
