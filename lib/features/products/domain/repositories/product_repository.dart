import '../entities/product.dart';

/// Both methods throw a `Failure` when they cannot complete.
abstract interface class ProductRepository {
  Future<List<Product>> getProducts();

  Future<Product> getProductById(String id);
}
