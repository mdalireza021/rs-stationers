import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';

part 'product_injection.g.dart';

@riverpod
ProductRepository productRepository(Ref ref) =>
    ProductRepositoryImpl(ref.watch(apiClientProvider));
