import 'dart:convert';

import '../../../../core/error/failures.dart';
import '../../../orders/domain/entities/order.dart';
import '../repositories/checkout_repository.dart';

/// Places an order without ever placing it twice.
///
/// When the outcome is unknown (timeout, lost response, busy store), trying
/// again with the same body reuses the idempotency key, so the server returns
/// the order it may already have placed. A changed form, or a clear refusal,
/// gets a new key. A newer shipping quote alone is not a change.
class PlaceOrder {
  PlaceOrder(this._repository, this._newKey);

  final CheckoutRepository _repository;
  final String Function() _newKey;

  String? _key;
  String? _body;
  Future<Order>? _inFlight;

  /// Whether an order may have been placed without the app hearing of it.
  bool get isRetryPending => _key != null && _inFlight == null;

  Future<Order> call(Map<String, dynamic> body) {
    final encoded = jsonEncode({...body}..remove('ShippingQuote'));
    // A double tap joins the request already on its way.
    if (_inFlight != null && encoded == _body) return _inFlight!;
    if (encoded != _body) {
      _key = _newKey();
      _body = encoded;
    }
    _key ??= _newKey();
    return _inFlight = _send(body, _key!).whenComplete(() => _inFlight = null);
  }

  Future<Order> _send(Map<String, dynamic> body, String key) async {
    try {
      final order = await _repository.confirm(body, key);
      _forget();
      return order;
    } on Failure catch (failure) {
      if (!isOutcomeUnknown(failure)) _forget();
      rethrow;
    }
  }

  void _forget() {
    _key = null;
    _body = null;
  }

  /// Whether the order may have been placed despite the error.
  static bool isOutcomeUnknown(Failure failure) => switch (failure) {
    NetworkFailure() ||
    ServerFailure() ||
    UnavailableFailure() ||
    RateLimitFailure() ||
    UnknownFailure() => true,
    _ => false,
  };
}
