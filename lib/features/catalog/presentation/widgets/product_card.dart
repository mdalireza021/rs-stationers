import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../cart/presentation/widgets/card_cart_control.dart';
import '../../domain/entities/product_summary.dart';
import '../../../../core/l10n/l10n.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.onUnavailable,
  });

  final ProductSummary product;
  final VoidCallback onTap;

  /// The store no longer sells it, so the list is out of date.
  final VoidCallback? onUnavailable;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppNetworkImage(
                      url: product.imageUrl,
                      label: product.name,
                      fallbackIcon: Icons.edit_note,
                    ),
                    Positioned(
                      top: Space.sm,
                      left: Space.sm,
                      child: Row(
                        spacing: Space.xs,
                        children: [
                          if (product.onSale)
                            _Badge(
                              label: context.tr(StringKeys.catalogBadgeSale),
                              color: context.store.offer,
                              textColor: context.store.onOffer,
                            ),
                          if (product.markAsNew)
                            _Badge(
                              label: context.tr(StringKeys.catalogBadgeNew),
                              color: context.colors.primary,
                              textColor: context.colors.onPrimary,
                            ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: Space.xs,
                      right: Space.xs,
                      bottom: Space.xs,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: CardCartControl(
                          product: product,
                          onOpen: onTap,
                          onUnavailable: onUnavailable,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(Space.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.titleSmall,
                      ),
                      const Spacer(),
                      if (product.onSale)
                        Text(
                          product.regularPriceLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.texts.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      Text(
                        product.priceLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.titleMedium?.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                      Text(
                        !product.inStock
                            ? context.tr(StringKeys.commonOutOfStock)
                            : product.isFreeShipping
                            ? context.tr(StringKeys.commonFreeDelivery)
                            : context.tr(StringKeys.commonInStock),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.labelSmall?.copyWith(
                          color: product.inStock
                              ? context.store.success
                              : context.colors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: Space.sm, vertical: 2),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(Corner.sm),
    ),
    child: Text(
      label,
      style: context.texts.labelSmall?.copyWith(
        color: textColor,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
