// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductPage _$ProductPageFromJson(Map<String, dynamic> json) => _ProductPage(
  items:
      (json['Items'] as List<dynamic>?)
          ?.map((e) => ProductSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductSummary>[],
  pageNumber: (json['PageNumber'] as num?)?.toInt() ?? 1,
  totalCount: (json['TotalCount'] as num?)?.toInt() ?? 0,
  totalPages: (json['TotalPages'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ProductPageToJson(_ProductPage instance) =>
    <String, dynamic>{
      'Items': instance.items.map((e) => e.toJson()).toList(),
      'PageNumber': instance.pageNumber,
      'TotalCount': instance.totalCount,
      'TotalPages': instance.totalPages,
    };

_ListingFilters _$ListingFiltersFromJson(Map<String, dynamic> json) =>
    _ListingFilters(
      priceRange: json['PriceRange'] == null
          ? null
          : PriceRange.fromJson(json['PriceRange'] as Map<String, dynamic>),
      brands:
          (json['Brands'] as List<dynamic>?)
              ?.map((e) => FilterBrand.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FilterBrand>[],
      attributes:
          (json['Attributes'] as List<dynamic>?)
              ?.map((e) => FilterAttribute.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FilterAttribute>[],
    );

Map<String, dynamic> _$ListingFiltersToJson(_ListingFilters instance) =>
    <String, dynamic>{
      'PriceRange': instance.priceRange?.toJson(),
      'Brands': instance.brands.map((e) => e.toJson()).toList(),
      'Attributes': instance.attributes.map((e) => e.toJson()).toList(),
    };

_PriceRange _$PriceRangeFromJson(Map<String, dynamic> json) =>
    _PriceRange(min: json['Min'] as String, max: json['Max'] as String);

Map<String, dynamic> _$PriceRangeToJson(_PriceRange instance) =>
    <String, dynamic>{'Min': instance.min, 'Max': instance.max};

_FilterBrand _$FilterBrandFromJson(Map<String, dynamic> json) => _FilterBrand(
  brandId: (json['BrandId'] as num).toInt(),
  name: json['Name'] as String,
  count: (json['Count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$FilterBrandToJson(_FilterBrand instance) =>
    <String, dynamic>{
      'BrandId': instance.brandId,
      'Name': instance.name,
      'Count': instance.count,
    };

_FilterAttribute _$FilterAttributeFromJson(Map<String, dynamic> json) =>
    _FilterAttribute(
      key: json['Key'] as String,
      name: json['Name'] as String,
      unit: json['Unit'] as String?,
      values:
          (json['Values'] as List<dynamic>?)
              ?.map((e) => FilterValue.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FilterValue>[],
    );

Map<String, dynamic> _$FilterAttributeToJson(_FilterAttribute instance) =>
    <String, dynamic>{
      'Key': instance.key,
      'Name': instance.name,
      'Unit': instance.unit,
      'Values': instance.values.map((e) => e.toJson()).toList(),
    };

_FilterValue _$FilterValueFromJson(Map<String, dynamic> json) => _FilterValue(
  value: json['Value'] as String,
  label: json['Label'] as String,
  count: (json['Count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$FilterValueToJson(_FilterValue instance) =>
    <String, dynamic>{
      'Value': instance.value,
      'Label': instance.label,
      'Count': instance.count,
    };
