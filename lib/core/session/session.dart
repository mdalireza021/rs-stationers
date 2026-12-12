import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'token_store.dart';

part 'session.g.dart';

/// Overridden in `main` once the id has been loaded.
@Riverpod(keepAlive: true)
String deviceId(Ref ref) => throw UnimplementedError('deviceId not loaded');

/// The token found on launch. Overridden in `main`.
@Riverpod(keepAlive: true)
String? initialToken(Ref ref) => null;

@Riverpod(keepAlive: true)
TokenStore tokenStore(Ref ref) => const SecureTokenStore();

/// The customer token, or null for a guest.
///
/// Anything that depends on who is shopping watches this so it reloads on sign
/// in and sign out.
@Riverpod(keepAlive: true)
class Session extends _$Session {
  @override
  String? build() => ref.watch(initialTokenProvider);

  Future<void> signIn(String token) async {
    // First, so a late 401 for the old token cannot sign the new one out.
    state = token;
    await ref.read(tokenStoreProvider).write(token);
  }

  Future<void> signOut() async {
    state = null;
    await ref.read(tokenStoreProvider).delete();
  }

  /// The server rejected the token: signs out and tells the app, which asks
  /// the shopper to sign in again.
  Future<void> expire() async {
    await signOut();
    ref.read(sessionExpiryProvider.notifier).bump();
  }
}

/// Counts the sessions the server has ended. The app listens to show the
/// sign-in page; a sign out the shopper chose does not count.
@Riverpod(keepAlive: true)
class SessionExpiry extends _$SessionExpiry {
  @override
  int build() => 0;

  void bump() => state++;
}

@riverpod
bool isSignedIn(Ref ref) => ref.watch(sessionProvider) != null;
