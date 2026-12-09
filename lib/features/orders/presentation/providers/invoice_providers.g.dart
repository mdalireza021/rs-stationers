// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(invoices)
final invoicesProvider = InvoicesProvider._();

final class InvoicesProvider
    extends $FunctionalProvider<Invoices, Invoices, Invoices>
    with $Provider<Invoices> {
  InvoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'invoicesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$invoicesHash();

  @$internal
  @override
  $ProviderElement<Invoices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Invoices create(Ref ref) {
    return invoices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Invoices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Invoices>(value),
    );
  }
}

String _$invoicesHash() => r'ce8fe2881d0f6e7dd84fc2f4a583860304407e76';
