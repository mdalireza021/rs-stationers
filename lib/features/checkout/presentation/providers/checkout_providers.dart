import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../orders/domain/entities/order.dart';
import '../../checkout_injection.dart';
import '../../domain/entities/checkout_form.dart';

part 'checkout_providers.g.dart';

@riverpod
Future<Order> checkoutSummary(Ref ref, CheckoutForm form) {
  ref.watch(sessionProvider);
  return ref.watch(checkoutRepositoryProvider).getSummary(form.toBody());
}
