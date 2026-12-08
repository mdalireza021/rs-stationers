import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

enum BannerTone { error, warning, success, info }

/// An inline notice, announced to screen readers when it appears.
class NoticeBanner extends StatelessWidget {
  const NoticeBanner({
    super.key,
    required this.message,
    this.tone = BannerTone.error,
  });

  final String message;
  final BannerTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final store = context.store;
    final (background, foreground, icon) = switch (tone) {
      BannerTone.error => (
        colors.errorContainer,
        colors.onErrorContainer,
        Icons.error_outline,
      ),
      BannerTone.warning => (
        store.warningContainer,
        store.warning,
        Icons.warning_amber_rounded,
      ),
      BannerTone.success => (
        store.successContainer,
        store.success,
        Icons.check_circle_outline,
      ),
      BannerTone.info => (
        colors.secondaryContainer,
        colors.onSecondaryContainer,
        Icons.info_outline,
      ),
    };
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(Space.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(Corner.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: foreground),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Text(message, style: TextStyle(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}
