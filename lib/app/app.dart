import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/language_provider.dart';
import '../core/l10n/strings.dart';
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
    // Keeps the saved language valid once the store's languages are known.
    ref.listen(availableLanguagesProvider, (_, next) {
      final languages = next.value;
      if (languages == null) return;
      ref
          .read(selectedLanguageProvider.notifier)
          .reconcile(languages, ref.read(deviceLocaleProvider));
    });
    final strings = ref.watch(appStringsProvider);
    // For code with no context to read the labels from.
    AppStrings.current = strings;
    final language = ref.watch(currentLanguageProvider);
    final parts = language?.localeParts;
    return MaterialApp.router(
      scaffoldMessengerKey: ref.watch(messengerKeyProvider),
      title: 'Rs Stationers',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(appThemeModeProvider),
      locale: parts == null ? null : Locale(parts.language, parts.country),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: [
        for (final code in kMaterialSupportedLanguages) Locale(code),
      ],
      builder: (context, child) {
        Widget body = StoreGate(child: child!);
        // The store says which way its language is written.
        if (language != null) {
          body = Directionality(
            textDirection: language.isRtl
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: body,
          );
        }
        return AppStringsScope(strings: strings, child: body);
      },
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
