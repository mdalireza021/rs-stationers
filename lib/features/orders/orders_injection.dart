import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/order_repository_impl.dart';
import 'domain/repositories/order_repository.dart';

part 'orders_injection.g.dart';

@riverpod
OrderRepository orderRepository(Ref ref) =>
    OrderRepositoryImpl(ref.watch(apiClientProvider));
