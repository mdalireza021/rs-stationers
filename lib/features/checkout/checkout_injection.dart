import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../core/network/dio_provider.dart';
import '../../core/session/session.dart';
import 'data/checkout_repository_impl.dart';
import 'domain/repositories/checkout_repository.dart';
import 'domain/usecases/place_order.dart';

part 'checkout_injection.g.dart';

@riverpod
CheckoutRepository checkoutRepository(Ref ref) =>
    CheckoutRepositoryImpl(ref.watch(apiClientProvider));

/// Kept alive so a retry after leaving checkout still uses the same key.
@Riverpod(keepAlive: true)
PlaceOrder placeOrder(Ref ref) {
  ref.watch(sessionProvider);
  return PlaceOrder(
    ref.watch(checkoutRepositoryProvider),
    () => const Uuid().v4(),
  );
}
