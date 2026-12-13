import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../network/dio_provider.dart';
import '../network/endpoints.dart';
import 'app_strings.dart';
import 'language_provider.dart';

export 'app_strings.dart' show AppStrings;
part 'strings.g.dart';

/// Hands the current labels down the widget tree.
class AppStringsScope extends InheritedWidget {
  const AppStringsScope({
    super.key,
    required this.strings,
    required super.child,
  });

  final AppStrings strings;

  static AppStrings of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStringsScope>()?.strings ??
      AppStrings.english;

  @override
  bool updateShouldNotify(AppStringsScope oldWidget) =>
      !identical(strings, oldWidget.strings);
}

extension TrContext on BuildContext {
  /// A label in the language in use. Rebuilds when the language changes.
  String tr(String key, [Map<String, Object?>? args]) =>
      AppStringsScope.of(this)(key, args);
}

/// The server's labels for the language in use, or none if they cannot be had.
/// The built-in English covers whatever is missing.
@Riverpod(keepAlive: true)
Future<Map<String, String>> languageResources(Ref ref) async {
  // Watched so the labels reload with the language; the header carries it.
  ref.watch(selectedLanguageProvider);
  try {
    final response = await ref
        .watch(apiClientProvider)
        .get(Endpoints.languageResources, anonymous: true);
    final resources = response.object['Resources'];
    if (resources is! Map) return const {};
    return {
      for (final entry in resources.entries)
        if (entry.value is String) '${entry.key}': entry.value as String,
    };
  } catch (_) {
    return const {};
  }
}

@Riverpod(keepAlive: true)
AppStrings appStrings(Ref ref) =>
    AppStrings.merge(ref.watch(languageResourcesProvider).value ?? const {});
