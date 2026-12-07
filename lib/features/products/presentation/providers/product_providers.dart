import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/product.dart';
import '../../products_injection.dart';

part 'product_providers.g.dart';

@riverpod
Future<List<Product>> productList(Ref ref) => ref.watch(getProductsProvider)();

@riverpod
Future<Product> productDetail(Ref ref, String id) =>
    ref.watch(getProductByIdProvider)(id);
