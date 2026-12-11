import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/brand.dart';
import '../domain/entities/category.dart';
import '../domain/entities/listing.dart';
import '../domain/entities/listing_query.dart';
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
  Future<List<Brand>> getBrands() async {
    final response = await _api.get(Endpoints.brands);
    return response.list.map(Brand.fromJson).toList();
  }

  @override
  Future<Listing> getListing(
    ListingSource source,
    ListingQuery query, {
    required int page,
  }) async {
    final (path, fixed) = switch (source) {
      CategorySource(:final slug) => (
        Endpoints.categoryProducts(slug),
        <String, dynamic>{},
      ),
      BrandSource(:final id) => (Endpoints.products, {'BrandIds': '$id'}),
      SearchSource(:final words) => (Endpoints.products, {'Search': words}),
    };
    Future<ProductPage> products() async => ProductPage.fromJson(
      (await _api.get(
        path,
        query: {
          'PageNumber': page,
          'PageSize': 20,
          ...query.toParameters(),
          ...fixed,
        },
      )).object,
    );

    if (page > 1) return Listing(products: await products());

    final results = await Future.wait<Object>([products(), _header(source)]);
    final header = results[1] as Listing;
    return header.copyWith(products: results[0] as ProductPage);
  }

  Future<Listing> _header(ListingSource source) async {
    const empty = Listing(products: ProductPage());
    switch (source) {
      case CategorySource(:final slug):
        final details = CategoryDetails.fromJson(
          (await _api.get(Endpoints.category(slug))).object,
        );
        return empty.copyWith(
          name: details.name,
          breadcrumb: details.breadcrumb,
          subCategories: details.subcategories,
          filters: await _filters({'CategoryId': details.categoryId}),
        );
      case BrandSource(:final id):
        // The list screen still works without the brand's name.
        final brand = await getBrands().then(
          (all) => all.where((b) => b.brandId == id).firstOrNull,
          onError: (_) => null,
        );
        final filters = await _filters(const {});
        return empty.copyWith(
          name: brand?.name,
          // The choices cover the whole store, and the brand is already set.
          filters: filters?.copyWith(brands: const []),
        );
      case SearchSource(:final words):
        return empty.copyWith(filters: await _filters({'Search': words}));
    }
  }

  /// Without the choices the products can still be browsed.
  Future<ListingFilters?> _filters(Map<String, dynamic> query) async {
    try {
      final response = await _api.get(Endpoints.filters, query: query);
      return ListingFilters.fromJson(response.object);
    } catch (_) {
      return null;
    }
  }
}
