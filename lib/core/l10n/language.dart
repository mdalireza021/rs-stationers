/// A language the store offers, from `GET /storefront/languages`.
class Language {
  const Language({
    required this.id,
    required this.name,
    required this.nativeName,
    required this.code,
    this.locale,
    this.isRtl = false,
    this.isDefault = false,
  });

  /// Lenient: one odd value must not hide the whole list.
  factory Language.fromJson(Map<String, dynamic> json) {
    final name = json['Name'] as String? ?? '';
    final native = json['NativeName'] as String?;
    return Language(
      id: (json['Id'] as num?)?.toInt() ?? 0,
      name: name,
      nativeName: (native == null || native.trim().isEmpty) ? name : native,
      code: (json['Code'] as String? ?? '').trim().toLowerCase(),
      locale: json['Locale'] as String?,
      isRtl: json['IsRtl'] as bool? ?? false,
      isDefault: json['IsDefault'] as bool? ?? false,
    );
  }

  final int id;
  final String name;

  /// Shown in the picker: people recognise their own language.
  final String nativeName;

  /// What goes in `Accept-Language`. Lower case, e.g. `bn`, `pt-br`.
  final String code;

  /// Culture for dates and numbers, e.g. `bn-BD`.
  final String? locale;
  final bool isRtl;
  final bool isDefault;

  /// The Flutter locale, e.g. `bn`, or `pt` + `BR` for `pt-br`.
  ({String language, String? country}) get localeParts {
    final parts = code.split(RegExp('[-_]'));
    return (
      language: parts.first,
      country: parts.length > 1 ? parts[1].toUpperCase() : null,
    );
  }
}

/// Reads the `Languages` of the languages answer. Entries without a code are
/// dropped, since nothing could be asked for in them.
List<Language> parseLanguages(Map<String, dynamic> data) => [
  for (final item in (data['Languages'] as List<dynamic>? ?? const []))
    if (item is Map<String, dynamic>)
      if (Language.fromJson(item) case final language
          when language.code.isNotEmpty)
        language,
];

/// The language used when none is asked for.
Language? defaultLanguage(List<Language> languages) {
  for (final language in languages) {
    if (language.isDefault) return language;
  }
  return languages.isEmpty ? null : languages.first;
}
