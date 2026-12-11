// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_cart_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The quantities asked for on product cards and not yet confirmed, by variant
/// id. What is confirmed is in the cart itself.

@ProviderFor(QuickCartController)
final quickCartControllerProvider = QuickCartControllerProvider._();

/// The quantities asked for on product cards and not yet confirmed, by variant
/// id. What is confirmed is in the cart itself.
final class QuickCartControllerProvider
    extends $NotifierProvider<QuickCartController, Map<int, int>> {
  /// The quantities asked for on product cards and not yet confirmed, by variant
  /// id. What is confirmed is in the cart itself.
  QuickCartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quickCartControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quickCartControllerHash();

  @$internal
  @override
  QuickCartController create() => QuickCartController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<int, int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<int, int>>(value),
    );
  }
}

String _$quickCartControllerHash() =>
    r'f3557d7fd1a094a9efad8a86844c7fe3278fd9a4';

/// The quantities asked for on product cards and not yet confirmed, by variant
/// id. What is confirmed is in the cart itself.

abstract class _$QuickCartController extends $Notifier<Map<int, int>> {
  Map<int, int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Map<int, int>, Map<int, int>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<int, int>, Map<int, int>>,
              Map<int, int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
