import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

/// Store settings read on launch. Every property may be null.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    bool? showHomepageSlider,
    bool? showFeaturedProducts,
    String? androidVersion,
    // The server's spelling.
    bool? andriodForceUpdate,
    String? playStoreUrl,
    @JsonKey(name: 'IOSVersion') String? iosVersion,
    @JsonKey(name: 'IOSForceUpdate') bool? iosForceUpdate,
    String? appStoreUrl,
    String? logoUrl,
    bool? storeClosed,
    bool? wishlistEnabled,
    bool? shoppingCartEnabled,
    bool? allowCustomersToUploadAvatars,
    int? avatarMaximumSizeBytes,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

/// Whether [current] is a lower dotted version than [required].
bool isOlderVersion(String current, String required) {
  List<int> parts(String version) => [
    for (final part in version.split('+').first.split('.'))
      int.tryParse(part.trim()) ?? 0,
  ];
  final a = parts(current);
  final b = parts(required);
  for (var i = 0; i < a.length || i < b.length; i++) {
    final left = i < a.length ? a[i] : 0;
    final right = i < b.length ? b[i] : 0;
    if (left != right) return left < right;
  }
  return false;
}
