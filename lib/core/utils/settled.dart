/// Completes when [future] does, whatever its outcome, for pull to refresh:
/// the screen shows the error itself.
Future<void> settled(Future<Object?> future) =>
    future.then<void>((_) {}, onError: (_) {});
