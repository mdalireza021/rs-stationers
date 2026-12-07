import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

@freezed
abstract class Product with _$Product {
  const Product._();

  const factory Product({
    required String id,
    required String name,
    required String description,
    required String category,
    required double price,
    required int stock,
    String? imageUrl,
  }) = _Product;

  bool get inStock => stock > 0;
}
