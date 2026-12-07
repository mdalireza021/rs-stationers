/// The one place prices are formatted. Change [currencySymbol] if needed.
const currencySymbol = '৳';

String formatPrice(double amount) =>
    '$currencySymbol${amount.toStringAsFixed(2)}';
