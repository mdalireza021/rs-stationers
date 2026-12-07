import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/cart_repository_impl.dart';
import 'domain/repositories/cart_repository.dart';

part 'cart_injection.g.dart';

@riverpod
CartRepository cartRepository(Ref ref) =>
    CartRepositoryImpl(ref.watch(apiClientProvider));
