// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Coupons the signed-in customer may try.

@ProviderFor(availableCoupons)
final availableCouponsProvider = AvailableCouponsProvider._();

/// Coupons the signed-in customer may try.

final class AvailableCouponsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AvailableCoupon>>,
          List<AvailableCoupon>,
          FutureOr<List<AvailableCoupon>>
        >
    with
        $FutureModifier<List<AvailableCoupon>>,
        $FutureProvider<List<AvailableCoupon>> {
  /// Coupons the signed-in customer may try.
  AvailableCouponsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availableCouponsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availableCouponsHash();

  @$internal
  @override
  $FutureProviderElement<List<AvailableCoupon>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AvailableCoupon>> create(Ref ref) {
    return availableCoupons(ref);
  }
}

String _$availableCouponsHash() => r'da4b13b605cd2a2d1dcb9ad52901963a247ad5d9';

/// The applied coupon, checked again by the server. It is read again when the
/// cart changes (a product, variant or quantity), when the shopper changes and
/// when the delivery address changes (the key), so the shipping method that
/// follows from the address is covered too.

@ProviderFor(appliedCoupon)
final appliedCouponProvider = AppliedCouponFamily._();

/// The applied coupon, checked again by the server. It is read again when the
/// cart changes (a product, variant or quantity), when the shopper changes and
/// when the delivery address changes (the key), so the shipping method that
/// follows from the address is covered too.

final class AppliedCouponProvider
    extends
        $FunctionalProvider<
          AsyncValue<CouponBreakdown>,
          CouponBreakdown,
          FutureOr<CouponBreakdown>
        >
    with $FutureModifier<CouponBreakdown>, $FutureProvider<CouponBreakdown> {
  /// The applied coupon, checked again by the server. It is read again when the
  /// cart changes (a product, variant or quantity), when the shopper changes and
  /// when the delivery address changes (the key), so the shipping method that
  /// follows from the address is covered too.
  AppliedCouponProvider._({
    required AppliedCouponFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'appliedCouponProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$appliedCouponHash();

  @override
  String toString() {
    return r'appliedCouponProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CouponBreakdown> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CouponBreakdown> create(Ref ref) {
    final argument = this.argument as int?;
    return appliedCoupon(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AppliedCouponProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$appliedCouponHash() => r'a3f9aca2a5680f8c25b94ccdd0909ead59937e8a';

/// The applied coupon, checked again by the server. It is read again when the
/// cart changes (a product, variant or quantity), when the shopper changes and
/// when the delivery address changes (the key), so the shipping method that
/// follows from the address is covered too.

final class AppliedCouponFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CouponBreakdown>, int?> {
  AppliedCouponFamily._()
    : super(
        retry: null,
        name: r'appliedCouponProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The applied coupon, checked again by the server. It is read again when the
  /// cart changes (a product, variant or quantity), when the shopper changes and
  /// when the delivery address changes (the key), so the shipping method that
  /// follows from the address is covered too.

  AppliedCouponProvider call(int? shippingAddressId) =>
      AppliedCouponProvider._(argument: shippingAddressId, from: this);

  @override
  String toString() => r'appliedCouponProvider';
}

/// Applies and removes the coupon one request at a time, then makes checkout
/// read its totals again from the server. Nothing is worked out here.

@ProviderFor(CouponAction)
final couponActionProvider = CouponActionProvider._();

/// Applies and removes the coupon one request at a time, then makes checkout
/// read its totals again from the server. Nothing is worked out here.
final class CouponActionProvider
    extends $NotifierProvider<CouponAction, CouponActionState> {
  /// Applies and removes the coupon one request at a time, then makes checkout
  /// read its totals again from the server. Nothing is worked out here.
  CouponActionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'couponActionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$couponActionHash();

  @$internal
  @override
  CouponAction create() => CouponAction();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CouponActionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CouponActionState>(value),
    );
  }
}

String _$couponActionHash() => r'4c03e416c27ad5a8b1837777180713d8093311f3';

/// Applies and removes the coupon one request at a time, then makes checkout
/// read its totals again from the server. Nothing is worked out here.

abstract class _$CouponAction extends $Notifier<CouponActionState> {
  CouponActionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CouponActionState, CouponActionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CouponActionState, CouponActionState>,
              CouponActionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
