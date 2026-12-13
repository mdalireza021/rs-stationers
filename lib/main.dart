import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/l10n/language_provider.dart';
import 'core/push/push_handlers.dart';
import 'core/session/device_id.dart';
import 'core/session/session.dart';
import 'core/session/token_store.dart';
import 'core/theme/theme_mode_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final session = await restoreSession(preferences, const SecureTokenStore());
  try {
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  } catch (error) {
    // The store works without Firebase; only notifications are lost.
    debugPrint('Firebase did not start: $error');
  }

  runApp(
    ProviderScope(
      // Riverpod retries failed providers by default. It is turned off so errors
      // reach the UI at once, and rate limits are not hammered.
      retry: (_, _) => null,
      overrides: [
        deviceIdProvider.overrideWithValue(session.deviceId),
        initialTokenProvider.overrideWithValue(session.token),
        initialThemeModeProvider.overrideWithValue(readThemeMode(preferences)),
        initialLanguageCodeProvider.overrideWithValue(
          readLanguageCode(preferences),
        ),
      ],
      child: const App(),
    ),
  );
}
