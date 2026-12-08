import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'skeleton.dart';

/// A cached remote picture, or an icon when there is none or it fails.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.label,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_outlined,
  });

  final String? url;
  final String? label;
  final BoxFit fit;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: context.colors.surfaceContainerHigh,
      child: Center(child: Icon(fallbackIcon, color: context.colors.outline)),
    );
    final url = this.url;
    if (url == null || url.isEmpty) return fallback;
    return Semantics(
      image: true,
      label: label,
      child: CachedNetworkImage(
        imageUrl: url,
        fit: fit,
        placeholder: (_, _) => const Skeleton(radius: 0),
        errorWidget: (_, _, _) => fallback,
      ),
    );
  }
}
