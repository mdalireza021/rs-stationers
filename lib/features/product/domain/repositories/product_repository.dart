import '../entities/product_details.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class ProductRepository {
  Future<ProductDetails> getProduct(String slug);
}
