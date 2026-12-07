import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

/// The product as the API sends it. Adjust the keys to match the backend.
@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String category,
    required double price,
    @Default(0) int stock,
    String? imageUrl,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Product toEntity() => Product(
    id: id,
    name: name,
    description: description,
    category: category,
    price: price,
    stock: stock,
    imageUrl: imageUrl,
  );
}
