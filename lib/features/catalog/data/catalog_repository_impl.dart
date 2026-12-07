import '../../../core/network/api_client.dart';
import '../domain/entities/category.dart';
import '../domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<Category>> getCategories() async {
    final response = await _api.get('/catalog/categories');
    return response.list.map(Category.fromJson).toList();
  }
}
