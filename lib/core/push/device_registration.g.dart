// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_registration.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Asked once for each launch.

@ProviderFor(notificationPermission)
final notificationPermissionProvider = NotificationPermissionProvider._();

/// Asked once for each launch.

final class NotificationPermissionProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Asked once for each launch.
  NotificationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return notificationPermission(ref);
  }
}

String _$notificationPermissionHash() =>
    r'be4f0c9959f066a0c92e014178f73f093e80cbbf';

/// This phone's push token, or null when there is none to be had.

@ProviderFor(fcmToken)
final fcmTokenProvider = FcmTokenProvider._();

/// This phone's push token, or null when there is none to be had.

final class FcmTokenProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, FutureOr<String?>>
    with $FutureModifier<String?>, $FutureProvider<String?> {
  /// This phone's push token, or null when there is none to be had.
  FcmTokenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fcmTokenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fcmTokenHash();

  @$internal
  @override
  $FutureProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String?> create(Ref ref) {
    return fcmToken(ref);
  }
}

String _$fcmTokenHash() => r'21ed9fdc7d5323043acf2afa1523efe0f369bda9';

/// Whether the splash page has let the shopper in.

@ProviderFor(Launched)
final launchedProvider = LaunchedProvider._();

/// Whether the splash page has let the shopper in.
final class LaunchedProvider extends $NotifierProvider<Launched, bool> {
  /// Whether the splash page has let the shopper in.
  LaunchedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'launchedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$launchedHash();

  @$internal
  @override
  Launched create() => Launched();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$launchedHash() => r'884bd49b4a261c1e26820bc57354b67777ec1113';

/// Whether the splash page has let the shopper in.

abstract class _$Launched extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Tells the store where to send this phone's notifications.
///
/// Runs on launch, after sign in, sign out and a rejected token, and when the
/// push token changes. A failure is not shown: the next run tries again.

@ProviderFor(deviceRegistration)
final deviceRegistrationProvider = DeviceRegistrationProvider._();

/// Tells the store where to send this phone's notifications.
///
/// Runs on launch, after sign in, sign out and a rejected token, and when the
/// push token changes. A failure is not shown: the next run tries again.

final class DeviceRegistrationProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Tells the store where to send this phone's notifications.
  ///
  /// Runs on launch, after sign in, sign out and a rejected token, and when the
  /// push token changes. A failure is not shown: the next run tries again.
  DeviceRegistrationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceRegistrationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceRegistrationHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return deviceRegistration(ref);
  }
}

String _$deviceRegistrationHash() =>
    r'60c38392a4458ddc32e9c43139c891b6bc595835';
