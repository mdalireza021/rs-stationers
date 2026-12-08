/// Client-side checks that mirror the server's rules, so mistakes show next to
/// the field before anything is sent.
abstract final class Validators {
  static String? required(String? value, [String label = 'This field']) =>
      (value ?? '').trim().isEmpty ? '$label is required' : null;

  static String? email(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Email is required';
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)
        ? null
        : 'Enter a valid email';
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
    if (text.isEmpty) return 'Phone is required';
    return RegExp(r'^\+?\d{7,15}$').hasMatch(text)
        ? null
        : 'Enter 7 to 15 digits';
  }

  static String? newPassword(String? value) {
    final length = (value ?? '').length;
    if (length < 6) return 'Use at least 6 characters';
    return length > 128 ? 'Use at most 128 characters' : null;
  }
}
