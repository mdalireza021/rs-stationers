import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

/// A node of the category tree.
@freezed
abstract class Category with _$Category {
  const factory Category({
    required int categoryId,
    required String name,
    required String slug,
    String? imageUrl,
    @Default(false) bool showOnHomepage,
    @Default(<Category>[]) List<Category> children,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

/// A step of a breadcrumb.
@freezed
abstract class CategoryLink with _$CategoryLink {
  const factory CategoryLink({
    required int categoryId,
    required String name,
    required String slug,
  }) = _CategoryLink;

  factory CategoryLink.fromJson(Map<String, dynamic> json) =>
      _$CategoryLinkFromJson(json);
}

/// The heading of a category page.
@freezed
abstract class CategoryDetails with _$CategoryDetails {
  const factory CategoryDetails({
    required int categoryId,
    required String name,
    required String slug,
    String? description,
    @Default(<CategoryLink>[]) List<CategoryLink> breadcrumb,
    @Default(<Category>[]) List<Category> subcategories,
  }) = _CategoryDetails;

  factory CategoryDetails.fromJson(Map<String, dynamic> json) =>
      _$CategoryDetailsFromJson(json);
}
