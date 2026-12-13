// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'strings.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The server's labels for the language in use, or none if they cannot be had.
/// The built-in English covers whatever is missing.

@ProviderFor(languageResources)
final languageResourcesProvider = LanguageResourcesProvider._();

/// The server's labels for the language in use, or none if they cannot be had.
/// The built-in English covers whatever is missing.

final class LanguageResourcesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, String>>,
          Map<String, String>,
          FutureOr<Map<String, String>>
        >
    with
        $FutureModifier<Map<String, String>>,
        $FutureProvider<Map<String, String>> {
  /// The server's labels for the language in use, or none if they cannot be had.
  /// The built-in English covers whatever is missing.
  LanguageResourcesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageResourcesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageResourcesHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, String>> create(Ref ref) {
    return languageResources(ref);
  }
}

String _$languageResourcesHash() => r'e9c39cfb0128087fa41a4d9754a3f483ce67b9b7';

@ProviderFor(appStrings)
final appStringsProvider = AppStringsProvider._();

final class AppStringsProvider
    extends $FunctionalProvider<AppStrings, AppStrings, AppStrings>
    with $Provider<AppStrings> {
  AppStringsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appStringsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appStringsHash();

  @$internal
  @override
  $ProviderElement<AppStrings> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppStrings create(Ref ref) {
    return appStrings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppStrings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppStrings>(value),
    );
  }
}

String _$appStringsHash() => r'06bdb384ee60b491155611f2fb94ae3b65fc75d4';
