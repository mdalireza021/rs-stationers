import '../l10n/l10n.dart';

/// Client-side checks that mirror the server's rules, so mistakes show next to
/// the field before anything is sent.
abstract final class Validators {
  static String? required(String? value, [String? label]) =>
      (value ?? '').trim().isEmpty
      ? tr(StringKeys.validationRequired, {
          'label': label ?? tr(StringKeys.validationThisField),
        })
      : null;

  static String? email(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return tr(StringKeys.validationEmailRequired);
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)
        ? null
        : tr(StringKeys.validationEmailInvalid);
  }

  static String? optionalEmail(String? value) =>
      (value ?? '').trim().isEmpty ? null : email(value);

  /// Drops the spacing people type into phone numbers.
  static String cleanPhone(String value) =>
      value.replaceAll(RegExp(r'[\s\-().]'), '');

  static String? optionalPhone(String? value) =>
      cleanPhone(value ?? '').isEmpty ? null : phone(value);

  static String? phone(String? value) {
    final text = cleanPhone(value ?? '');
    if (text.isEmpty) return tr(StringKeys.validationPhoneRequired);
    return RegExp(r'^\+?\d{7,15}$').hasMatch(text)
        ? null
        : tr(StringKeys.validationPhoneInvalid);
  }

  static String? newPassword(String? value) {
    final length = (value ?? '').length;
    if (length < 6) return tr(StringKeys.validationPasswordTooShort);
    return length > 128 ? tr(StringKeys.validationPasswordTooLong) : null;
  }
}
