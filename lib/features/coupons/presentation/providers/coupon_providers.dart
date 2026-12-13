import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../checkout/presentation/providers/checkout_providers.dart';
import '../../coupons_injection.dart';
import '../../domain/entities/coupon.dart';
import '../coupon_messages.dart';
import '../../../../core/l10n/l10n.dart';

part 'coupon_providers.g.dart';

/// Coupons the signed-in customer may try.
@riverpod
Future<List<AvailableCoupon>> availableCoupons(Ref ref) {
  ref.watch(sessionProvider);
  return ref.watch(couponsRepositoryProvider).available();
}

/// The applied coupon, checked again by the server. It is read again when the
/// cart changes (a product, variant or quantity), when the shopper changes and
/// when the delivery address changes (the key), so the shipping method that
/// follows from the address is covered too.
@riverpod
Future<CouponBreakdown> appliedCoupon(Ref ref, int? shippingAddressId) {
  ref.watch(sessionProvider);
  // Only what the coupon depends on: the lines and their quantities. A cart
  // that is merely being read again does not ask the server twice.
  ref.watch(
    cartControllerProvider.select(
      (cart) => cart.value?.items
          .map((i) => '${i.id}:${i.variantId}x${i.quantity}')
          .join(','),
    ),
  );
  return ref
      .watch(couponsRepositoryProvider)
      .applied(shippingAddressId: shippingAddressId);
}

/// The result of the last apply or remove, for the screen to show.
class CouponActionState {
  const CouponActionState({this.busy = false, this.message, this.isError});

  /// A request is under way: further taps are ignored.
  final bool busy;
  final String? message;
  final bool? isError;
}

/// Applies and removes the coupon one request at a time, then makes checkout
/// read its totals again from the server. Nothing is worked out here.
@riverpod
class CouponAction extends _$CouponAction {
  @override
  CouponActionState build() {
    ref.watch(sessionProvider);
    return const CouponActionState();
  }

  Future<bool> apply(String code, {int? shippingAddressId}) async {
    if (state.busy) return false;
    final trimmed = code.trim();
    if (trimmed.isEmpty) {
      state = CouponActionState(
        message: tr(StringKeys.couponsEnterCode),
        isError: true,
      );
      return false;
    }
    state = const CouponActionState(busy: true);
    try {
      final result = await ref
          .read(couponsRepositoryProvider)
          .apply(trimmed, shippingAddressId: shippingAddressId);
      if (!ref.mounted) return true;
      _refresh();
      state = CouponActionState(
        message: tr(StringKeys.couponsApplied, {
          'code': result.couponCode ?? trimmed.toUpperCase(),
        }),
        isError: false,
      );
      return true;
    } catch (error) {
      if (!ref.mounted) return false;
      state = CouponActionState(
        message: couponFailureMessage(error),
        isError: true,
      );
      return false;
    }
  }

  Future<bool> remove({int? shippingAddressId}) async {
    if (state.busy) return false;
    state = const CouponActionState(busy: true);
    try {
      await ref
          .read(couponsRepositoryProvider)
          .remove(shippingAddressId: shippingAddressId);
      if (!ref.mounted) return true;
      _refresh();
      state = CouponActionState(
        message: tr(StringKeys.couponsRemoved),
        isError: false,
      );
      return true;
    } catch (error) {
      if (!ref.mounted) return false;
      state = CouponActionState(
        message: couponFailureMessage(error),
        isError: true,
      );
      return false;
    }
  }

  void _refresh() {
    ref.invalidate(appliedCouponProvider);
    ref.invalidate(checkoutSummaryProvider);
  }
}
