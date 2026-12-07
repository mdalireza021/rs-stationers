import '../entities/category.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class CatalogRepository {
  Future<List<Category>> getCategories();
}
