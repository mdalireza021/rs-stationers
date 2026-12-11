// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  categoryId: (json['CategoryId'] as num).toInt(),
  name: json['Name'] as String,
  slug: json['Slug'] as String,
  imageUrl: json['ImageUrl'] as String?,
  showOnHomepage: json['ShowOnHomepage'] as bool? ?? false,
  children:
      (json['Children'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Category>[],
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'CategoryId': instance.categoryId,
  'Name': instance.name,
  'Slug': instance.slug,
  'ImageUrl': instance.imageUrl,
  'ShowOnHomepage': instance.showOnHomepage,
  'Children': instance.children.map((e) => e.toJson()).toList(),
};

_CategoryLink _$CategoryLinkFromJson(Map<String, dynamic> json) =>
    _CategoryLink(
      categoryId: (json['CategoryId'] as num).toInt(),
      name: json['Name'] as String,
      slug: json['Slug'] as String,
    );

Map<String, dynamic> _$CategoryLinkToJson(_CategoryLink instance) =>
    <String, dynamic>{
      'CategoryId': instance.categoryId,
      'Name': instance.name,
      'Slug': instance.slug,
    };

_CategoryDetails _$CategoryDetailsFromJson(Map<String, dynamic> json) =>
    _CategoryDetails(
      categoryId: (json['CategoryId'] as num).toInt(),
      name: json['Name'] as String,
      slug: json['Slug'] as String,
      description: json['Description'] as String?,
      breadcrumb:
          (json['Breadcrumb'] as List<dynamic>?)
              ?.map((e) => CategoryLink.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CategoryLink>[],
      subcategories:
          (json['Subcategories'] as List<dynamic>?)
              ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Category>[],
    );

Map<String, dynamic> _$CategoryDetailsToJson(_CategoryDetails instance) =>
    <String, dynamic>{
      'CategoryId': instance.categoryId,
      'Name': instance.name,
      'Slug': instance.slug,
      'Description': instance.description,
      'Breadcrumb': instance.breadcrumb.map((e) => e.toJson()).toList(),
      'Subcategories': instance.subcategories.map((e) => e.toJson()).toList(),
    };
