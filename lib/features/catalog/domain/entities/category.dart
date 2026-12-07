import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

/// A node of the category tree.
@freezed
abstract class Category with _$Category {
  const factory Category({
    required int id,
    required String name,
    String? seName,
    String? pictureUrl,
    @Default(false) bool showOnHomepage,
    @Default(<Category>[]) List<Category> subCategories,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}
