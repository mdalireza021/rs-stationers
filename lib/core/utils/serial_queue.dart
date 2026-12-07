/// Runs actions one after another, so an older server answer never replaces a
/// newer one.
class SerialQueue {
  Future<void> _tail = Future.value();

  Future<T> add<T>(Future<T> Function() action) {
    final result = _tail.then((_) => action());
    _tail = result.then((_) {}, onError: (_) {});
    return result;
  }
}
