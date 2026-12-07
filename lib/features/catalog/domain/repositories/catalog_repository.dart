import '../entities/category.dart';
import '../entities/listing.dart';
import '../entities/listing_query.dart';
import '../entities/manufacturer.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class CatalogRepository {
  Future<List<Category>> getCategories();

  Future<List<Manufacturer>> getManufacturers();

  Future<Listing> getListing(
    ListingSource source,
    ListingQuery query, {
    required int page,
  });
}
