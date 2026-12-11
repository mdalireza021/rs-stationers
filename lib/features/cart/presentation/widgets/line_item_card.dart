import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/banners.dart';
import '../../domain/entities/cart.dart';

/// A cart or wishlist line: picture, name, options, price, warnings and the
/// list's own [actions].
class LineItemCard extends StatelessWidget {
  const LineItemCard({
    super.key,
    required this.item,
    required this.onOpen,
    required this.actions,
    this.busy = false,
  });

  final LineItem item;
  final VoidCallback? onOpen;
  final Widget actions;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          if (busy) const LinearProgressIndicator(minHeight: 2),
          InkWell(
            onTap: onOpen,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.md,
                Space.md,
                Space.md,
                Space.sm,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(Corner.sm),
                    child: SizedBox.square(
                      dimension: 80,
                      child: AppNetworkImage(
                        url:
                            item.picture?.thumbImageUrl ??
                            item.picture?.imageUrl,
                        label: item.picture?.alternateText,
                        fallbackIcon: Icons.edit_note,
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.productName, style: context.texts.titleSmall),
                        if ((item.attributeInfo ?? '').isNotEmpty)
                          Text(
                            item.attributeInfo!,
                            style: context.texts.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        const SizedBox(height: Space.xs),
                        Text(
                          '${item.formattedUnitPrice ?? ''} each',
                          style: context.texts.bodySmall,
                        ),
                        Text(
                          item.formattedSubTotal ?? '',
                          style: context.texts.titleMedium?.copyWith(
                            color: context.colors.primary,
                          ),
                        ),
                        if ((item.discount ?? 0) > 0 &&
                            item.formattedDiscount != null)
                          Text(
                            'You save ${item.formattedDiscount}',
                            style: context.texts.labelSmall?.copyWith(
                              color: context.store.success,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (item.warnings.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.md),
              child: NoticeBanner(
                tone: BannerTone.warning,
                message: item.warnings.join('\n'),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.md,
              Space.sm,
              Space.sm,
              Space.sm,
            ),
            child: actions,
          ),
        ],
      ),
    );
  }
}
