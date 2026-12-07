// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Listing _$ListingFromJson(Map<String, dynamic> json) => _Listing(
  name: json['Name'] as String?,
  description: json['Description'] as String?,
  breadcrumb:
      (json['Breadcrumb'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Category>[],
  subCategories:
      (json['SubCategories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Category>[],
  products: ProductPage.fromJson(json['Products'] as Map<String, dynamic>),
  filters: json['Filters'] == null
      ? null
      : ListingFilters.fromJson(json['Filters'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ListingToJson(_Listing instance) => <String, dynamic>{
  'Name': instance.name,
  'Description': instance.description,
  'Breadcrumb': instance.breadcrumb.map((e) => e.toJson()).toList(),
  'SubCategories': instance.subCategories.map((e) => e.toJson()).toList(),
  'Products': instance.products.toJson(),
  'Filters': instance.filters?.toJson(),
};

_ProductPage _$ProductPageFromJson(Map<String, dynamic> json) => _ProductPage(
  items:
      (json['Items'] as List<dynamic>?)
          ?.map((e) => ProductSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductSummary>[],
  pageNumber: (json['PageNumber'] as num?)?.toInt() ?? 1,
  totalItems: (json['TotalItems'] as num?)?.toInt() ?? 0,
  totalPages: (json['TotalPages'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ProductPageToJson(_ProductPage instance) =>
    <String, dynamic>{
      'Items': instance.items.map((e) => e.toJson()).toList(),
      'PageNumber': instance.pageNumber,
      'TotalItems': instance.totalItems,
      'TotalPages': instance.totalPages,
    };

_ListingFilters _$ListingFiltersFromJson(Map<String, dynamic> json) =>
    _ListingFilters(
      priceRange: json['PriceRange'] == null
          ? null
          : PriceRange.fromJson(json['PriceRange'] as Map<String, dynamic>),
      manufacturers:
          (json['Manufacturers'] as List<dynamic>?)
              ?.map((e) => FilterBrand.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FilterBrand>[],
      specifications:
          (json['Specifications'] as List<dynamic>?)
              ?.map(
                (e) => FilterSpecification.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <FilterSpecification>[],
    );

Map<String, dynamic> _$ListingFiltersToJson(_ListingFilters instance) =>
    <String, dynamic>{
      'PriceRange': instance.priceRange?.toJson(),
      'Manufacturers': instance.manufacturers.map((e) => e.toJson()).toList(),
      'Specifications': instance.specifications.map((e) => e.toJson()).toList(),
    };

_PriceRange _$PriceRangeFromJson(Map<String, dynamic> json) =>
    _PriceRange(min: json['Min'] as num, max: json['Max'] as num);

Map<String, dynamic> _$PriceRangeToJson(_PriceRange instance) =>
    <String, dynamic>{'Min': instance.min, 'Max': instance.max};

_FilterBrand _$FilterBrandFromJson(Map<String, dynamic> json) =>
    _FilterBrand(id: (json['Id'] as num).toInt(), name: json['Name'] as String);

Map<String, dynamic> _$FilterBrandToJson(_FilterBrand instance) =>
    <String, dynamic>{'Id': instance.id, 'Name': instance.name};

_FilterSpecification _$FilterSpecificationFromJson(Map<String, dynamic> json) =>
    _FilterSpecification(
      name: json['Name'] as String,
      values:
          (json['Values'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$FilterSpecificationToJson(
  _FilterSpecification instance,
) => <String, dynamic>{'Name': instance.name, 'Values': instance.values};
