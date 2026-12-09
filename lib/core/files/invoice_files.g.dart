// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_files.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Replaced in tests.

@ProviderFor(invoiceFiles)
final invoiceFilesProvider = InvoiceFilesProvider._();

/// Replaced in tests.

final class InvoiceFilesProvider
    extends $FunctionalProvider<InvoiceFiles, InvoiceFiles, InvoiceFiles>
    with $Provider<InvoiceFiles> {
  /// Replaced in tests.
  InvoiceFilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'invoiceFilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$invoiceFilesHash();

  @$internal
  @override
  $ProviderElement<InvoiceFiles> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  InvoiceFiles create(Ref ref) {
    return invoiceFiles(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InvoiceFiles value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InvoiceFiles>(value),
    );
  }
}

String _$invoiceFilesHash() => r'e88d16de6025b2351819cda873b8a2ed26fa3a4b';
