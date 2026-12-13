import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../catalog/domain/entities/product_summary.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/entities/home_slider.dart';
import '../../home_injection.dart';
import '../../../../core/l10n/language_provider.dart';

part 'home_providers.g.dart';

@Riverpod(keepAlive: true)
Future<String> appVersion(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;

@Riverpod(keepAlive: true)
Future<AppSettings> appSettings(Ref ref) {
  ref.watch(selectedLanguageProvider);
  return ref.watch(homeRepositoryProvider).getSettings();
}

@riverpod
Future<HomeSlider> homeSlider(Ref ref) {
  ref.watch(sessionProvider);
  // The server translates this text.
  ref.watch(selectedLanguageProvider);
  return ref.watch(homeRepositoryProvider).getSlider();
}

@riverpod
Future<List<ProductSummary>> featuredProducts(Ref ref) {
  ref.watch(sessionProvider);
  // The server translates this text.
  ref.watch(selectedLanguageProvider);
  return ref.watch(homeRepositoryProvider).getFeaturedProducts();
}

/// The store can switch these off. On until it says otherwise.
@riverpod
bool wishlistOn(Ref ref) =>
    ref.watch(appSettingsProvider).value?.wishlistEnabled ?? true;

@riverpod
bool cartOn(Ref ref) =>
    ref.watch(appSettingsProvider).value?.shoppingCartEnabled ?? true;
