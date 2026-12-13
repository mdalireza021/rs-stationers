// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The code found on launch. Overridden in `main`.

@ProviderFor(initialLanguageCode)
final initialLanguageCodeProvider = InitialLanguageCodeProvider._();

/// The code found on launch. Overridden in `main`.

final class InitialLanguageCodeProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// The code found on launch. Overridden in `main`.
  InitialLanguageCodeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialLanguageCodeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialLanguageCodeHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return initialLanguageCode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$initialLanguageCodeHash() =>
    r'53f29cc1e66ac527e96685dc1a1e4f1aefbfd3f6';

/// The language the customer chose, by `Code`, or null for the store default.
///
/// Sent as `Accept-Language`. Anything showing text that the server
/// translates watches this so it reloads when the language changes.

@ProviderFor(SelectedLanguage)
final selectedLanguageProvider = SelectedLanguageProvider._();

/// The language the customer chose, by `Code`, or null for the store default.
///
/// Sent as `Accept-Language`. Anything showing text that the server
/// translates watches this so it reloads when the language changes.
final class SelectedLanguageProvider
    extends $NotifierProvider<SelectedLanguage, String?> {
  /// The language the customer chose, by `Code`, or null for the store default.
  ///
  /// Sent as `Accept-Language`. Anything showing text that the server
  /// translates watches this so it reloads when the language changes.
  SelectedLanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLanguageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLanguageHash();

  @$internal
  @override
  SelectedLanguage create() => SelectedLanguage();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$selectedLanguageHash() => r'a315abd07bb3f18a4d974df947879d70757f476b';

/// The language the customer chose, by `Code`, or null for the store default.
///
/// Sent as `Accept-Language`. Anything showing text that the server
/// translates watches this so it reloads when the language changes.

abstract class _$SelectedLanguage extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Active languages of the store, default first in the owner's order.

@ProviderFor(availableLanguages)
final availableLanguagesProvider = AvailableLanguagesProvider._();

/// Active languages of the store, default first in the owner's order.

final class AvailableLanguagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Language>>,
          List<Language>,
          FutureOr<List<Language>>
        >
    with $FutureModifier<List<Language>>, $FutureProvider<List<Language>> {
  /// Active languages of the store, default first in the owner's order.
  AvailableLanguagesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availableLanguagesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availableLanguagesHash();

  @$internal
  @override
  $FutureProviderElement<List<Language>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Language>> create(Ref ref) {
    return availableLanguages(ref);
  }
}

String _$availableLanguagesHash() =>
    r'85c427251c425fcaca5dc5a4ee09d9008ed06250';

/// The phone's language, to pick a first language. Replaced in tests.

@ProviderFor(deviceLocale)
final deviceLocaleProvider = DeviceLocaleProvider._();

/// The phone's language, to pick a first language. Replaced in tests.

final class DeviceLocaleProvider
    extends $FunctionalProvider<Locale, Locale, Locale>
    with $Provider<Locale> {
  /// The phone's language, to pick a first language. Replaced in tests.
  DeviceLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceLocaleHash();

  @$internal
  @override
  $ProviderElement<Locale> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Locale create(Ref ref) {
    return deviceLocale(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$deviceLocaleHash() => r'81c58216a195cb37feb814f03b5e99bbd2099aab';

/// The language in use, once the list is known.

@ProviderFor(currentLanguage)
final currentLanguageProvider = CurrentLanguageProvider._();

/// The language in use, once the list is known.

final class CurrentLanguageProvider
    extends $FunctionalProvider<Language?, Language?, Language?>
    with $Provider<Language?> {
  /// The language in use, once the list is known.
  CurrentLanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentLanguageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentLanguageHash();

  @$internal
  @override
  $ProviderElement<Language?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Language? create(Ref ref) {
    return currentLanguage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Language? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Language?>(value),
    );
  }
}

String _$currentLanguageHash() => r'972e1c905196beb80ea3c57e80fddc2a85f41aea';

@ProviderFor(isRtl)
final isRtlProvider = IsRtlProvider._();

final class IsRtlProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsRtlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isRtlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isRtlHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isRtl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isRtlHash() => r'4ef7b5077d8d40dc863dd47bce51dd2df20d92d4';
