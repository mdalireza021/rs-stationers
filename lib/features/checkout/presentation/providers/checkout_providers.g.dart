// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(shippingEstimate)
final shippingEstimateProvider = ShippingEstimateFamily._();

final class ShippingEstimateProvider
    extends
        $FunctionalProvider<
          AsyncValue<ShippingEstimate>,
          ShippingEstimate,
          FutureOr<ShippingEstimate>
        >
    with $FutureModifier<ShippingEstimate>, $FutureProvider<ShippingEstimate> {
  ShippingEstimateProvider._({
    required ShippingEstimateFamily super.from,
    required (int, int?) super.argument,
  }) : super(
         retry: null,
         name: r'shippingEstimateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shippingEstimateHash();

  @override
  String toString() {
    return r'shippingEstimateProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<ShippingEstimate> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ShippingEstimate> create(Ref ref) {
    final argument = this.argument as (int, int?);
    return shippingEstimate(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ShippingEstimateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shippingEstimateHash() => r'16364c8b29fa95494a3c6eb68cc631de410dc33e';

final class ShippingEstimateFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ShippingEstimate>, (int, int?)> {
  ShippingEstimateFamily._()
    : super(
        retry: null,
        name: r'shippingEstimateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ShippingEstimateProvider call(int districtId, int? cityId) =>
      ShippingEstimateProvider._(argument: (districtId, cityId), from: this);

  @override
  String toString() => r'shippingEstimateProvider';
}

@ProviderFor(checkoutSummary)
final checkoutSummaryProvider = CheckoutSummaryFamily._();

final class CheckoutSummaryProvider
    extends $FunctionalProvider<AsyncValue<Order>, Order, FutureOr<Order>>
    with $FutureModifier<Order>, $FutureProvider<Order> {
  CheckoutSummaryProvider._({
    required CheckoutSummaryFamily super.from,
    required CheckoutForm super.argument,
  }) : super(
         retry: null,
         name: r'checkoutSummaryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$checkoutSummaryHash();

  @override
  String toString() {
    return r'checkoutSummaryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Order> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Order> create(Ref ref) {
    final argument = this.argument as CheckoutForm;
    return checkoutSummary(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckoutSummaryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$checkoutSummaryHash() => r'f04261518dd80fabc0253cb65737e42e3f0b29f4';

final class CheckoutSummaryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Order>, CheckoutForm> {
  CheckoutSummaryFamily._()
    : super(
        retry: null,
        name: r'checkoutSummaryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CheckoutSummaryProvider call(CheckoutForm form) =>
      CheckoutSummaryProvider._(argument: form, from: this);

  @override
  String toString() => r'checkoutSummaryProvider';
}
