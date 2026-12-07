/// Runs actions one after another, so an older server answer never replaces a
/// newer one.
class SerialQueue {
  Future<void> _tail = Future.value();

  /// [hold] runs after [action], whatever its outcome. The caller does not wait
  /// for it, but the next action does.
  Future<T> add<T>(
    Future<T> Function() action, {
    Future<void> Function()? hold,
  }) {
    final result = _tail.then((_) => action());
    _tail = result
        .then<void>((_) => hold?.call(), onError: (_) => hold?.call())
        .catchError((_) {});
    return result;
  }
}
