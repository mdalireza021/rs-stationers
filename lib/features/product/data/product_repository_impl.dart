import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/product_details.dart';
import '../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<ProductDetails> getProduct(String slug) async =>
      ProductDetails.fromJson((await _api.get(Endpoints.product(slug))).object);
}
