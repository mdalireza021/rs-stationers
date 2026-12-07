// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_injection.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(checkoutRepository)
final checkoutRepositoryProvider = CheckoutRepositoryProvider._();

final class CheckoutRepositoryProvider
    extends
        $FunctionalProvider<
          CheckoutRepository,
          CheckoutRepository,
          CheckoutRepository
        >
    with $Provider<CheckoutRepository> {
  CheckoutRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkoutRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkoutRepositoryHash();

  @$internal
  @override
  $ProviderElement<CheckoutRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CheckoutRepository create(Ref ref) {
    return checkoutRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CheckoutRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CheckoutRepository>(value),
    );
  }
}

String _$checkoutRepositoryHash() =>
    r'912e05714374d4b0bd2a6795baaeb9b7ceb6ba33';

/// Kept alive so a retry after leaving checkout still uses the same key.

@ProviderFor(placeOrder)
final placeOrderProvider = PlaceOrderProvider._();

/// Kept alive so a retry after leaving checkout still uses the same key.

final class PlaceOrderProvider
    extends $FunctionalProvider<PlaceOrder, PlaceOrder, PlaceOrder>
    with $Provider<PlaceOrder> {
  /// Kept alive so a retry after leaving checkout still uses the same key.
  PlaceOrderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeOrderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeOrderHash();

  @$internal
  @override
  $ProviderElement<PlaceOrder> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlaceOrder create(Ref ref) {
    return placeOrder(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaceOrder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaceOrder>(value),
    );
  }
}

String _$placeOrderHash() => r'6d4304478b2b1e85bbcfa8f220b9d72d8c65529c';
