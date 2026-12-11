// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductController)
final productControllerProvider = ProductControllerFamily._();

final class ProductControllerProvider
    extends $AsyncNotifierProvider<ProductController, ProductViewState> {
  ProductControllerProvider._({
    required ProductControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productControllerHash();

  @override
  String toString() {
    return r'productControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductController create() => ProductController();

  @override
  bool operator ==(Object other) {
    return other is ProductControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productControllerHash() => r'9d8e328919f7924020a7e12e90c8f8a1cb5eb505';

final class ProductControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductController,
          AsyncValue<ProductViewState>,
          ProductViewState,
          FutureOr<ProductViewState>,
          String
        > {
  ProductControllerFamily._()
    : super(
        retry: null,
        name: r'productControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductControllerProvider call(String slug) =>
      ProductControllerProvider._(argument: slug, from: this);

  @override
  String toString() => r'productControllerProvider';
}

abstract class _$ProductController extends $AsyncNotifier<ProductViewState> {
  late final _$args = ref.$arg as String;
  String get slug => _$args;

  FutureOr<ProductViewState> build(String slug);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ProductViewState>, ProductViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProductViewState>, ProductViewState>,
              AsyncValue<ProductViewState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
