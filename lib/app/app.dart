import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/push/device_registration.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_mode_provider.dart';
import '../features/home/presentation/widgets/store_gate.dart';
import 'router/app_router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The splash page sends the first registration. From then on this keeps it
    // current. Listened to, not watched: nothing on screen depends on it.
    if (ref.watch(launchedProvider)) {
      ref.listen(deviceRegistrationProvider, (_, _) {});
    }
    return MaterialApp.router(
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
