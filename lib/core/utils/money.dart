/// A price as the server sent it, with its currency. No arithmetic is done on
/// the device.
String formatMoney(String currency, String amount) =>
    currency.isEmpty ? amount : '$currency $amount';

/// An amount the server worked out, for display only: `tk 2,900.00`. Used
/// where the API sends numbers without a formatted text.
String formatTaka(num amount) {
  final fixed = amount.abs().toStringAsFixed(2);
  final dot = fixed.indexOf('.');
  final whole = fixed.substring(0, dot);
  final grouped = whole.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return 'tk ${amount < 0 ? '-' : ''}$grouped${fixed.substring(dot)}';
}

/// A server amount string for display, `BDT` + `"2400.00"` -> `tk 2,400.00`.
/// Only the digits are grouped: no arithmetic, no `double`.
String formatAmount(String currency, String amount) {
  final negative = amount.startsWith('-');
  final digits = negative ? amount.substring(1) : amount;
  final dot = digits.indexOf('.');
  final whole = dot < 0 ? digits : digits.substring(0, dot);
  final fraction = dot < 0 ? '' : digits.substring(dot);
  final grouped = whole.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  final sign = negative ? '-' : '';
  final symbol = currency == 'BDT' ? 'tk ' : '$currency ';
  return '$symbol$sign$grouped$fraction';
}
