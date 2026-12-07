import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/category.dart';
import '../domain/entities/listing.dart';
import '../domain/entities/listing_query.dart';
import '../domain/entities/manufacturer.dart';
import '../domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<Category>> getCategories() async {
    final response = await _api.get(Endpoints.categories);
    return response.list.map(Category.fromJson).toList();
  }

  @override
  Future<List<Manufacturer>> getManufacturers() async {
    final response = await _api.get(Endpoints.manufacturers);
    return response.list.map(Manufacturer.fromJson).toList();
  }

  @override
  Future<Listing> getListing(
    ListingSource source,
    ListingQuery query, {
    required int page,
  }) async {
    final (path, words) = switch (source) {
      CategorySource(:final id) => (Endpoints.categoryProducts(id), null),
      BrandSource(:final id) => (Endpoints.manufacturerProducts(id), null),
      SearchSource(:final words) => (Endpoints.search, words),
    };
    final response = await _api.get(
      path,
      query: {
        'q': words,
        'PageNumber': page,
        'PageSize': 20,
        ...query.toParameters(),
      },
    );
    return Listing.fromJson(response.object);
  }
}
