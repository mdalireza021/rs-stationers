import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/push/device_registration.dart';
import '../core/push/push_handlers.dart';
import '../core/session/session.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_mode_provider.dart';
import '../core/widgets/feedback.dart';
import '../features/home/presentation/widgets/store_gate.dart';
import '../features/orders/presentation/providers/invoice_providers.dart';
import 'router/app_router.dart';
import 'router/session_expired.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The splash page sends the first registration. From then on this keeps it
    // current. Listened to, not watched: nothing on screen depends on it.
    if (ref.watch(launchedProvider)) {
      ref.listen(deviceRegistrationProvider, (_, _) {});
      // Logs push messages and shows the ones the system does not.
      ref.listen(pushHandlersProvider, (_, _) {});
    }
    // The server ended the session: say so and ask for a new sign in.
    ref.listen(sessionExpiryProvider, (_, _) => handleSessionExpired(ref));
    // Answers taps on invoice notifications from the start.
    ref.listen(invoicesProvider, (_, _) {});
    return MaterialApp.router(
      scaffoldMessengerKey: ref.watch(messengerKeyProvider),
      title: 'Rs Stationers',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(appThemeModeProvider),
      builder: (context, child) => StoreGate(child: child!),
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
