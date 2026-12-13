import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_provider.dart';
import '../network/endpoints.dart';
import 'language.dart';

part 'language_provider.g.dart';

const _key = 'language_code';

/// The saved language code, or null. Read by `main`.
String? readLanguageCode(SharedPreferences preferences) =>
    preferences.getString(_key);

/// The code found on launch. Overridden in `main`.
@Riverpod(keepAlive: true)
String? initialLanguageCode(Ref ref) => null;

/// The language the customer chose, by `Code`, or null for the store default.
///
/// Sent as `Accept-Language`. Anything showing text that the server
/// translates watches this so it reloads when the language changes.
@Riverpod(keepAlive: true)
class SelectedLanguage extends _$SelectedLanguage {
  @override
  String? build() => ref.watch(initialLanguageCodeProvider);

  /// Uses [code] without saving it.
  void useForNow(String code) => state = code;

  /// Keeps the saved choice honest once the list is known: a language the
  /// owner switched off is dropped, and a first launch uses the phone's
  /// language when the store has it.
  void reconcile(List<Language> languages, Locale device) {
    if (languages.isEmpty) return;
    final saved = state;
    if (saved != null) {
      if (!languages.any((language) => language.code == saved)) set(null);
      return;
    }
    final full = '${device.languageCode}-${device.countryCode ?? ''}'
        .toLowerCase();
    final match =
        languages.where((l) => l.code == full).firstOrNull ??
        languages.where((l) => l.code == device.languageCode).firstOrNull;
    // Not saved: the next launch asks the phone again.
    if (match != null && match.code != defaultLanguage(languages)?.code) {
      useForNow(match.code);
    }
  }

  Future<void> set(String? code) async {
    state = code;
    final preferences = await SharedPreferences.getInstance();
    if (code == null) {
      await preferences.remove(_key);
    } else {
      await preferences.setString(_key, code);
    }
  }
}

/// Active languages of the store, default first in the owner's order.
@Riverpod(keepAlive: true)
Future<List<Language>> availableLanguages(Ref ref) async {
  final response = await ref
      .watch(apiClientProvider)
      .get(Endpoints.languages, anonymous: true);
  return parseLanguages(response.object);
}

/// The phone's language, to pick a first language. Replaced in tests.
@Riverpod(keepAlive: true)
Locale deviceLocale(Ref ref) => PlatformDispatcher.instance.locale;

/// The language in use, once the list is known.
@Riverpod(keepAlive: true)
Language? currentLanguage(Ref ref) {
  final languages = ref.watch(availableLanguagesProvider).value;
  if (languages == null || languages.isEmpty) return null;
  final code = ref.watch(selectedLanguageProvider);
  for (final language in languages) {
    if (language.code == code) return language;
  }
  return defaultLanguage(languages);
}

@riverpod
bool isRtl(Ref ref) => ref.watch(currentLanguageProvider)?.isRtl ?? false;
