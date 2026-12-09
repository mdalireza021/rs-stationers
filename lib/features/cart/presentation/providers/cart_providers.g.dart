// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cart writes and re-reads run one at a time, whether they come from the cart
/// itself or from a product card.

@ProviderFor(cartQueue)
final cartQueueProvider = CartQueueProvider._();

/// Cart writes and re-reads run one at a time, whether they come from the cart
/// itself or from a product card.

final class CartQueueProvider
    extends $FunctionalProvider<SerialQueue, SerialQueue, SerialQueue>
    with $Provider<SerialQueue> {
  /// Cart writes and re-reads run one at a time, whether they come from the cart
  /// itself or from a product card.
  CartQueueProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartQueueProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartQueueHash();

  @$internal
  @override
  $ProviderElement<SerialQueue> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SerialQueue create(Ref ref) {
    return cartQueue(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SerialQueue value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SerialQueue>(value),
    );
  }
}

String _$cartQueueHash() => r'296a77601fcc1986bf5665761465df762db21a7c';

@ProviderFor(CartController)
final cartControllerProvider = CartControllerProvider._();

final class CartControllerProvider
    extends $AsyncNotifierProvider<CartController, Cart> {
  CartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartControllerHash();

  @$internal
  @override
  CartController create() => CartController();
}

String _$cartControllerHash() => r'f8eb7b99471dd46f31a42bf91839760962f944c6';

abstract class _$CartController extends $AsyncNotifier<Cart> {
  FutureOr<Cart> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Cart>, Cart>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Cart>, Cart>,
              AsyncValue<Cart>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The number on the cart tab: what the server said last, whether it answered
/// the cart or a product card.

@ProviderFor(CartCount)
final cartCountProvider = CartCountProvider._();

/// The number on the cart tab: what the server said last, whether it answered
/// the cart or a product card.
final class CartCountProvider extends $NotifierProvider<CartCount, int> {
  /// The number on the cart tab: what the server said last, whether it answered
  /// the cart or a product card.
  CartCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartCountHash();

  @$internal
  @override
  CartCount create() => CartCount();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$cartCountHash() => r'746d414602d63d8ba95aa24172188140f60f4e12';

/// The number on the cart tab: what the server said last, whether it answered
/// the cart or a product card.

abstract class _$CartCount extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
