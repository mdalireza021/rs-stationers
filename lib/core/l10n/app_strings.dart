import 'english_strings.dart';

/// The app's labels in the language in use.
///
/// Starts from the built-in English, then the server's translation of each key
/// replaces it, so a key the language has not translated shows English and
/// nothing is ever blank.
class AppStrings {
  const AppStrings(this._labels);

  final Map<String, String> _labels;

  /// The labels the server has for the language, over the built-in English.
  factory AppStrings.merge(Map<String, String> server) => AppStrings({
    ...englishStrings,
    for (final entry in server.entries)
      if (entry.value.trim().isNotEmpty) entry.key: entry.value,
  });

  /// English only: before the server has answered, and in tests.
  static const english = AppStrings(englishStrings);

  /// What [tr] reads outside widgets (validators, coupon messages). Set by the
  /// app each time the labels change.
  static AppStrings current = english;

  /// The label for [key], with each `{name}` replaced from [args].
  String call(String key, [Map<String, Object?>? args]) {
    var text = _labels[key] ?? englishStrings[key] ?? key;
    if (args != null) {
      for (final entry in args.entries) {
        text = text.replaceAll('{${entry.key}}', '${entry.value}');
      }
    }
    return text;
  }
}

/// A label, for code that has no [BuildContext]. Prefer `context.tr`, which
/// also rebuilds the widget when the language changes.
String tr(String key, [Map<String, Object?>? args]) =>
    AppStrings.current(key, args);
