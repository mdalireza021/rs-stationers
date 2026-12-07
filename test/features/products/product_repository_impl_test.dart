import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/features/products/data/datasources/product_data_source.dart';
import 'package:rs_stationers/features/products/data/datasources/product_mock_data_source.dart';
import 'package:rs_stationers/features/products/data/models/product_model.dart';
import 'package:rs_stationers/features/products/data/repositories/product_repository_impl.dart';

class _FailingDataSource implements ProductDataSource {
  const _FailingDataSource(this.error);

  final Object error;

  @override
  Future<List<ProductModel>> fetchProducts() async => throw error;

  @override
  Future<ProductModel> fetchProduct(String id) async => throw error;
}

DioException _dioError(DioExceptionType type, [int? status]) {
  final options = RequestOptions(path: '/products');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<void>(requestOptions: options, statusCode: status),
  );
}

void main() {
  const repository = ProductRepositoryImpl(
    ProductMockDataSource(delay: Duration.zero),
  );

  test('returns products as entities', () async {
    final products = await repository.getProducts();

    expect(products, hasLength(4));
    expect(products.first.name, 'A4 Notebook');
    expect(products.first.inStock, isTrue);
  });

  test('throws NotFoundFailure for an unknown id', () {
    expect(
      repository.getProductById('missing'),
      throwsA(isA<NotFoundFailure>()),
    );
  });

  final cases = <String, (Object, TypeMatcher<Failure>)>{
    'no connection': (
      _dioError(DioExceptionType.connectionError),
      isA<NetworkFailure>(),
    ),
    '401': (
      _dioError(DioExceptionType.badResponse, 401),
      isA<UnauthorizedFailure>(),
    ),
    '404': (
      _dioError(DioExceptionType.badResponse, 404),
      isA<NotFoundFailure>(),
    ),
    '500': (_dioError(DioExceptionType.badResponse, 500), isA<ServerFailure>()),
    'bad data': (const FormatException(), isA<UnknownFailure>()),
  };

  cases.forEach((name, value) {
    final (error, matcher) = value;
    test('maps $name to a Failure', () {
      expect(
        ProductRepositoryImpl(_FailingDataSource(error)).getProducts(),
        throwsA(matcher),
      );
    });
  });
}
