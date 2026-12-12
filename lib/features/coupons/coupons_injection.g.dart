// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupons_injection.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(couponsRepository)
final couponsRepositoryProvider = CouponsRepositoryProvider._();

final class CouponsRepositoryProvider
    extends
        $FunctionalProvider<
          CouponsRepository,
          CouponsRepository,
          CouponsRepository
        >
    with $Provider<CouponsRepository> {
  CouponsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'couponsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$couponsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CouponsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CouponsRepository create(Ref ref) {
    return couponsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CouponsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CouponsRepository>(value),
    );
  }
}

String _$couponsRepositoryHash() => r'454b4890fb3f8c584ce04370c40c7109025d3130';
