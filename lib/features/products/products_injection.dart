/// Wires the products layers together. The only file that knows both the
/// concrete data classes and the use cases.
library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/config/env.dart';
import '../../core/network/dio_provider.dart';
import 'data/datasources/product_data_source.dart';
import 'data/datasources/product_mock_data_source.dart';
import 'data/datasources/product_remote_data_source.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';
import 'domain/usecases/get_product_by_id.dart';
import 'domain/usecases/get_products.dart';

part 'products_injection.g.dart';

@riverpod
ProductDataSource productDataSource(Ref ref) => Env.useMock
    ? const ProductMockDataSource()
    : ProductRemoteDataSource(ref.watch(dioProvider));

@riverpod
ProductRepository productRepository(Ref ref) =>
    ProductRepositoryImpl(ref.watch(productDataSourceProvider));

@riverpod
GetProducts getProducts(Ref ref) =>
    GetProducts(ref.watch(productRepositoryProvider));

@riverpod
GetProductById getProductById(Ref ref) =>
    GetProductById(ref.watch(productRepositoryProvider));
