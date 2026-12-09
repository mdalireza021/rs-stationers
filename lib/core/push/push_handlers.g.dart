// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_handlers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Null when Firebase did not start.

@ProviderFor(pushHandlers)
final pushHandlersProvider = PushHandlersProvider._();

/// Null when Firebase did not start.

final class PushHandlersProvider
    extends $FunctionalProvider<PushHandlers?, PushHandlers?, PushHandlers?>
    with $Provider<PushHandlers?> {
  /// Null when Firebase did not start.
  PushHandlersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushHandlersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushHandlersHash();

  @$internal
  @override
  $ProviderElement<PushHandlers?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PushHandlers? create(Ref ref) {
    return pushHandlers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PushHandlers? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PushHandlers?>(value),
    );
  }
}

String _$pushHandlersHash() => r'd8c1f972210e2c9b77daee88522b2991b5f507e2';
