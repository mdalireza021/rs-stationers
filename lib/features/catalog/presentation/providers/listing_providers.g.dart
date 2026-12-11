// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(brands)
final brandsProvider = BrandsProvider._();

final class BrandsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Brand>>,
          List<Brand>,
          FutureOr<List<Brand>>
        >
    with $FutureModifier<List<Brand>>, $FutureProvider<List<Brand>> {
  BrandsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brandsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$brandsHash();

  @$internal
  @override
  $FutureProviderElement<List<Brand>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Brand>> create(Ref ref) {
    return brands(ref);
  }
}

String _$brandsHash() => r'f365f00f95efd0fad4d299276d4ad10f1928b1f0';

@ProviderFor(ListingQueryController)
final listingQueryControllerProvider = ListingQueryControllerFamily._();

final class ListingQueryControllerProvider
    extends $NotifierProvider<ListingQueryController, ListingQuery> {
  ListingQueryControllerProvider._({
    required ListingQueryControllerFamily super.from,
    required ListingSource super.argument,
  }) : super(
         retry: null,
         name: r'listingQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listingQueryControllerHash();

  @override
  String toString() {
    return r'listingQueryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ListingQueryController create() => ListingQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListingQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListingQuery>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ListingQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listingQueryControllerHash() =>
    r'001010472fccd9f68e0daa4696a3ec866872243c';

final class ListingQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ListingQueryController,
          ListingQuery,
          ListingQuery,
          ListingQuery,
          ListingSource
        > {
  ListingQueryControllerFamily._()
    : super(
        retry: null,
        name: r'listingQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListingQueryControllerProvider call(ListingSource source) =>
      ListingQueryControllerProvider._(argument: source, from: this);

  @override
  String toString() => r'listingQueryControllerProvider';
}

abstract class _$ListingQueryController extends $Notifier<ListingQuery> {
  late final _$args = ref.$arg as ListingSource;
  ListingSource get source => _$args;

  ListingQuery build(ListingSource source);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ListingQuery, ListingQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListingQuery, ListingQuery>,
              ListingQuery,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(ListingController)
final listingControllerProvider = ListingControllerFamily._();

final class ListingControllerProvider
    extends $AsyncNotifierProvider<ListingController, ListingState> {
  ListingControllerProvider._({
    required ListingControllerFamily super.from,
    required ListingSource super.argument,
  }) : super(
         retry: null,
         name: r'listingControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listingControllerHash();

  @override
  String toString() {
    return r'listingControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ListingController create() => ListingController();

  @override
  bool operator ==(Object other) {
    return other is ListingControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listingControllerHash() => r'54fc8adfe3d6c6edc83c9a7352340d182e230d28';

final class ListingControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ListingController,
          AsyncValue<ListingState>,
          ListingState,
          FutureOr<ListingState>,
          ListingSource
        > {
  ListingControllerFamily._()
    : super(
        retry: null,
        name: r'listingControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListingControllerProvider call(ListingSource source) =>
      ListingControllerProvider._(argument: source, from: this);

  @override
  String toString() => r'listingControllerProvider';
}

abstract class _$ListingController extends $AsyncNotifier<ListingState> {
  late final _$args = ref.$arg as ListingSource;
  ListingSource get source => _$args;

  FutureOr<ListingState> build(ListingSource source);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ListingState>, ListingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ListingState>, ListingState>,
              AsyncValue<ListingState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
