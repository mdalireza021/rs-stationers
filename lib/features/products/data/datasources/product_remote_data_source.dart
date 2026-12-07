import 'package:dio/dio.dart';

import '../models/product_model.dart';
import 'product_data_source.dart';

/// Expects `GET /products` to return a JSON array and `GET /products/{id}`
/// a JSON object.
class ProductRemoteDataSource implements ProductDataSource {
  const ProductRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<ProductModel>> fetchProducts() async {
    final response = await _dio.get<List<dynamic>>('/products');
    return response.data!
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ProductModel> fetchProduct(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/products/${Uri.encodeComponent(id)}',
    );
    return ProductModel.fromJson(response.data!);
  }
}
