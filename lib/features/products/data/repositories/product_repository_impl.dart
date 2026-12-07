import '../../../../core/error/failure_mapper.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._dataSource);

  final ProductDataSource _dataSource;

  @override
  Future<List<Product>> getProducts() => _guard(() async {
    final models = await _dataSource.fetchProducts();
    return models.map((model) => model.toEntity()).toList();
  });

  @override
  Future<Product> getProductById(String id) => _guard(() async {
    final model = await _dataSource.fetchProduct(id);
    return model.toEntity();
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(mapToFailure(error), stackTrace);
    }
  }
}
