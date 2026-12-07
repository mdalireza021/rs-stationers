import '../../../core/network/api_client.dart';
import '../domain/entities/attribute_selection.dart';
import '../domain/entities/product_details.dart';
import '../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<(ProductDetails, ProductOffer)> getProduct(int id) async {
    final json = (await _api.get('/product/$id')).object;
    return (ProductDetails.fromJson(json), ProductOffer.fromJson(json));
  }

  @override
  Future<ProductOffer> getOffer(
    int id,
    List<AttributeSelection> selection,
  ) async {
    final response = await _api.post(
      '/product/$id/attributechange',
      data: {'Attributes': selection.map((s) => s.toJson()).toList()},
    );
    return ProductOffer.fromJson(response.object);
  }
}
