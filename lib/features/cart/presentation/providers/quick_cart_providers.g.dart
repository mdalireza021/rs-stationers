// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_cart_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuickCartController)
final quickCartControllerProvider = QuickCartControllerProvider._();

final class QuickCartControllerProvider
    extends $AsyncNotifierProvider<QuickCartController, QuickCart> {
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
}

String _$quickCartControllerHash() =>
    r'66ebfe31e8f9ed625b9a8f4907e6ec608d96347a';

abstract class _$QuickCartController extends $AsyncNotifier<QuickCart> {
  FutureOr<QuickCart> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuickCart>, QuickCart>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuickCart>, QuickCart>,
              AsyncValue<QuickCart>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
