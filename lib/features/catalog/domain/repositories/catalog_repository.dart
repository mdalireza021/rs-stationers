import '../entities/brand.dart';
import '../entities/category.dart';
import '../entities/listing.dart';
import '../entities/listing_query.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class CatalogRepository {
  Future<List<Category>> getCategories();

  Future<List<Brand>> getBrands();

  /// The first page also carries the heading and the filter choices.
  Future<Listing> getListing(
    ListingSource source,
    ListingQuery query, {
    required int page,
  });
}
