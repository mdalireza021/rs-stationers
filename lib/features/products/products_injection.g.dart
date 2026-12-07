// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_injection.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productDataSource)
final productDataSourceProvider = ProductDataSourceProvider._();

final class ProductDataSourceProvider
    extends
        $FunctionalProvider<
          ProductDataSource,
          ProductDataSource,
          ProductDataSource
        >
    with $Provider<ProductDataSource> {
  ProductDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productDataSourceHash();

  @$internal
  @override
  $ProviderElement<ProductDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductDataSource create(Ref ref) {
    return productDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductDataSource>(value),
    );
  }
}

String _$productDataSourceHash() => r'0f48a644d7c778cb80f83b19818417177d437fac';

@ProviderFor(productRepository)
final productRepositoryProvider = ProductRepositoryProvider._();

final class ProductRepositoryProvider
    extends
        $FunctionalProvider<
          ProductRepository,
          ProductRepository,
          ProductRepository
        >
    with $Provider<ProductRepository> {
  ProductRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProductRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductRepository create(Ref ref) {
    return productRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductRepository>(value),
    );
  }
}

String _$productRepositoryHash() => r'f2274f8bf8542afbc9b074da082fef0a4749c944';

@ProviderFor(getProducts)
final getProductsProvider = GetProductsProvider._();

final class GetProductsProvider
    extends $FunctionalProvider<GetProducts, GetProducts, GetProducts>
    with $Provider<GetProducts> {
  GetProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductsHash();

  @$internal
  @override
  $ProviderElement<GetProducts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetProducts create(Ref ref) {
    return getProducts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProducts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProducts>(value),
    );
  }
}

String _$getProductsHash() => r'6fda5cc44402187ec358d607a76f16d0a46623f0';

@ProviderFor(getProductById)
final getProductByIdProvider = GetProductByIdProvider._();

final class GetProductByIdProvider
    extends $FunctionalProvider<GetProductById, GetProductById, GetProductById>
    with $Provider<GetProductById> {
  GetProductByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductByIdHash();

  @$internal
  @override
  $ProviderElement<GetProductById> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetProductById create(Ref ref) {
    return getProductById(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductById value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductById>(value),
    );
  }
}

String _$getProductByIdHash() => r'b818224e21d48ee493206bffbe580841905fdfb8';
