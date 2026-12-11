/// A price as the server sent it, with its currency. No arithmetic is done on
/// the device.
String formatMoney(String currency, String amount) =>
    currency.isEmpty ? amount : '$currency $amount';
