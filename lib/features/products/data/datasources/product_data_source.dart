import '../models/product_model.dart';

abstract interface class ProductDataSource {
  Future<List<ProductModel>> fetchProducts();

  Future<ProductModel> fetchProduct(String id);
}
