// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrderHistoryController)
final orderHistoryControllerProvider = OrderHistoryControllerProvider._();

final class OrderHistoryControllerProvider
    extends $AsyncNotifierProvider<OrderHistoryController, OrderHistory> {
  OrderHistoryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderHistoryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderHistoryControllerHash();

  @$internal
  @override
  OrderHistoryController create() => OrderHistoryController();
}

String _$orderHistoryControllerHash() =>
    r'7bdbb7eaf7584b0ad90cc31febd8bfbced156ce7';

abstract class _$OrderHistoryController extends $AsyncNotifier<OrderHistory> {
  FutureOr<OrderHistory> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OrderHistory>, OrderHistory>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrderHistory>, OrderHistory>,
              AsyncValue<OrderHistory>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(OrderDetails)
final orderDetailsProvider = OrderDetailsFamily._();

final class OrderDetailsProvider
    extends $AsyncNotifierProvider<OrderDetails, Order> {
  OrderDetailsProvider._({
    required OrderDetailsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'orderDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orderDetailsHash();

  @override
  String toString() {
    return r'orderDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OrderDetails create() => OrderDetails();

  @override
  bool operator ==(Object other) {
    return other is OrderDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orderDetailsHash() => r'8a6bec9f1026c1776055910d84a174529feaba1b';

final class OrderDetailsFamily extends $Family
    with
        $ClassFamilyOverride<
          OrderDetails,
          AsyncValue<Order>,
          Order,
          FutureOr<Order>,
          int
        > {
  OrderDetailsFamily._()
    : super(
        retry: null,
        name: r'orderDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OrderDetailsProvider call(int orderId) =>
      OrderDetailsProvider._(argument: orderId, from: this);

  @override
  String toString() => r'orderDetailsProvider';
}

abstract class _$OrderDetails extends $AsyncNotifier<Order> {
  late final _$args = ref.$arg as int;
  int get orderId => _$args;

  FutureOr<Order> build(int orderId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Order>, Order>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Order>, Order>,
              AsyncValue<Order>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
