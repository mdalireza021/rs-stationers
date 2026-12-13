import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/push/device_registration.dart';
import '../../core/widgets/feedback.dart';
import 'app_router.dart';
import 'routes.dart';
import '../../core/l10n/l10n.dart';

String get sessionExpiredMessage => tr(StringKeys.authSessionExpired);

/// After the server ended the session: shows why and opens the sign in page
/// over Home. Pushed, not replaced, so signing in returns to Home.
///
/// Before the splash page has finished, only the sign out has happened: the
/// splash page goes on to Home by itself.
void handleSessionExpired(WidgetRef ref) {
  if (!ref.read(launchedProvider)) return;
  final router = ref.read(appRouterProvider);
  final current = router.routerDelegate.currentConfiguration.uri.path;
  final signingIn = current == Routes.login || current == Routes.register;

  if (!signingIn) {
    router.go(Routes.home);
    router.push<void>(Routes.login);
  }
  final messenger = ref.read(messengerKeyProvider).currentState;
  if (messenger != null) showMessageOn(messenger, sessionExpiredMessage);
}
