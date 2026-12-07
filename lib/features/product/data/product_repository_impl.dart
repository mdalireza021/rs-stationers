import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/attribute_selection.dart';
import '../domain/entities/product_details.dart';
import '../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<(ProductDetails, ProductOffer)> getProduct(int id) async {
    final json = (await _api.get(Endpoints.product(id))).object;
    return (ProductDetails.fromJson(json), ProductOffer.fromJson(json));
  }

  @override
  Future<ProductOffer> getOffer(
    int id,
    List<AttributeSelection> selection,
  ) async {
    final response = await _api.post(
      Endpoints.attributeChange(id),
      data: {'Attributes': selection.map((s) => s.toJson()).toList()},
    );
    return ProductOffer.fromJson(response.object);
  }
}
