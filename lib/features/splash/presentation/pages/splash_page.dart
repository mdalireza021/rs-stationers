import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rs_stationers/core/theme/app_colors.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/push/device_registration.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../../core/l10n/l10n.dart';

/// The first screen: reads the store settings and the push token, registers the
/// device, then opens Home.
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  /// The longest the push token may hold up the app.
  static const tokenWait = Duration(seconds: 5);

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  Object? _error;

  @override
  void initState() {
    super.initState();
    // Keeps the token fetch running while this page waits for it.
    ref.listenManual(fcmTokenProvider, (_, _) {});
    _start();
  }

  Future<void> _start() async {
    // Both are started before either is awaited, so they run in parallel.
    final token = ref
        .read(fcmTokenProvider.future)
        .timeout(SplashPage.tokenWait, onTimeout: () => null);
    final settings = ref.read(appSettingsProvider.future);
    // The forced update check needs it before the app can be opened.
    final version = ref
        .read(appVersionProvider.future)
        .then<void>((_) {}, onError: (_) {});

    try {
      await settings;
    } catch (error) {
      if (mounted) setState(() => _error = error);
      return;
    }
    await token;
    await version;
    // Lets StoreGate replace this page if the app must not be used.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;

    ref.read(launchedProvider.notifier).done();
    // Not awaited: Home does not wait for the answer.
    ref.read(deviceRegistrationProvider);
    context.go(Routes.home);
  }

  void _retry() {
    setState(() => _error = null);
    ref.invalidate(appSettingsProvider);
    _start();
  }

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/images/logo.png',
      width: 160,
      height: 160,
      semanticLabel: context.tr(StringKeys.appName),
    );
    final error = _error;
    return Scaffold(
      backgroundColor: Color(0xFF16120D),
      body: SafeArea(
        child: error == null
            ? Center(child: logo)
            : Column(
                children: [
                  const SizedBox(height: 48),
                  logo,
                  Expanded(
                    child: ErrorView(error: error, onRetry: _retry),
                  ),
                ],
              ),
      ),
    );
  }
}
