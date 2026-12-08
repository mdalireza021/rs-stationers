import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/open_link.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/app_settings.dart';
import '../providers/home_providers.dart';

/// Blocks the app while the store is closed or this version is no longer
/// supported. If the settings cannot be read, shopping carries on.
class StoreGate extends ConsumerWidget {
  const StoreGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider).value;
    if (settings == null) return child;

    if (settings.storeClosed ?? false) {
      return Scaffold(
        body: SafeArea(
          child: EmptyView(
            icon: Icons.storefront_outlined,
            title: 'We are closed for now',
            message: 'The store will be back soon.',
            action: FilledButton(
              onPressed: () => ref.invalidate(appSettingsProvider),
              child: const Text('Check again'),
            ),
          ),
        ),
      );
    }

    final isIos = defaultTargetPlatform == TargetPlatform.iOS;
    final force = isIos ? settings.iosForceUpdate : settings.andriodForceUpdate;
    final required = isIos ? settings.iosVersion : settings.androidVersion;
    final current = ref.watch(appVersionProvider).value;
    if ((force ?? false) &&
        required != null &&
        current != null &&
        isOlderVersion(current, required)) {
      final link = webLink(
        isIos ? settings.appStoreUrl : settings.playStoreUrl,
      );
      final store = isIos ? 'App Store' : 'Play Store';
      return Scaffold(
        // Its own context, so a message appears on this screen.
        body: Builder(
          builder: (context) => SafeArea(
            child: EmptyView(
              icon: Icons.system_update_outlined,
              title: 'Update required',
              message:
                  'Please update Rs Stationers from the $store to keep shopping.',
              action: link == null
                  ? null
                  : FilledButton(
                      onPressed: () => openWebLink(
                        context,
                        ref.read(linkOpenerProvider),
                        link,
                      ),
                      child: const Text('Update'),
                    ),
            ),
          ),
        ),
      );
    }
    return child;
  }
}
