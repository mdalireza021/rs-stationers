import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/widgets/store_html.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/layout.dart';
import '../../../cart/presentation/widgets/add_to_cart_bar.dart';
import '../providers/product_providers.dart';
import '../widgets/attribute_picker.dart';
import '../widgets/product_gallery.dart';

class ProductPage extends ConsumerWidget {
  const ProductPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = productControllerProvider(slug);
    final value = ref.watch(provider);
    final state = value.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Product details')),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(provider),
        data: (state) => _ProductBody(state: state, slug: slug),
      ),
      bottomNavigationBar: state == null
          ? null
          : AddToCartBar(state: state, slug: slug),
    );
  }
}

class _ProductBody extends ConsumerWidget {
  const _ProductBody({required this.state, required this.slug});

  final ProductViewState state;
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = state.product;
    final variant = state.variant;
    final controller = ref.read(productControllerProvider(slug).notifier);
    final pictures = (variant?.images.isNotEmpty ?? false)
        ? variant!.images
        : product.images;
    final description = product.description;
    final brand = product.brand;

    Widget section(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(top: Space.md),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: context.texts.titleMedium),
              const SizedBox(height: Space.md),
              child,
            ],
          ),
        ),
      ),
    );

    return ListView(
      padding: const EdgeInsets.only(bottom: Space.xl),
      children: [
        ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // A variant with its own pictures starts at its first.
              ProductGallery(
                key: ValueKey(pictures.firstOrNull?.url),
                pictures: pictures,
              ),
              Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (brand != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.only(right: Space.md),
                          ),
                          onPressed: () =>
                              context.push(Routes.brand(brand.brandId)),
                          child: Text(brand.name),
                        ),
                      ),
                    Text(product.name, style: context.texts.headlineSmall),
                    if (product.shortDescription != null) ...[
                      const SizedBox(height: Space.xs),
                      Text(
                        product.shortDescription!,
                        style: context.texts.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: Space.md),
                    if (variant == null)
                      const Text('This product cannot be bought now.')
                    else ...[
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: Space.md,
                        children: [
                          Text(
                            variant.priceLabel,
                            style: context.texts.headlineSmall?.copyWith(
                              color: context.colors.primary,
                            ),
                          ),
                          if (variant.onSale) ...[
                            Text(
                              variant.regularPriceLabel,
                              style: context.texts.titleMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Chip(
                              label: const Text('Sale'),
                              backgroundColor: context.store.offer,
                              labelStyle: TextStyle(
                                color: context.store.onOffer,
                              ),
                              side: BorderSide.none,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: Space.sm),
                      Text(
                        variant.availabilityLabel,
                        style: context.texts.labelLarge?.copyWith(
                          color: variant.isAvailable
                              ? context.store.success
                              : context.colors.error,
                        ),
                      ),
                      if (variant.sku.isNotEmpty)
                        Text(
                          'SKU: ${variant.sku}',
                          style: context.texts.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                    ],
                    for (final option in product.options) ...[
                      const SizedBox(height: Space.xl),
                      AttributePicker(
                        option: option,
                        selected: state.selected[option.attributeId],
                        available: (id) => product.variants.any(
                          (v) => v.optionIds.contains(id),
                        ),
                        onSelect: (id) =>
                            controller.select(option.attributeId, id),
                      ),
                    ],
                    section(
                      'Delivery and payment',
                      Column(
                        children: [
                          if (product.isFreeShipping)
                            const _InfoRow(
                              icon: Icons.local_shipping_outlined,
                              text: 'Free delivery',
                            ),
                          if (product.deliveryEstimate != null)
                            _InfoRow(
                              icon: Icons.schedule,
                              text: product.deliveryEstimate!,
                            ),
                          const _InfoRow(
                            icon: Icons.payments_outlined,
                            text: 'Cash on delivery',
                          ),
                        ],
                      ),
                    ),
                    if (description != null && description.isNotEmpty)
                      section('Description', StoreHtml(description)),
                    if (product.specifications.isNotEmpty)
                      section(
                        'Specifications',
                        Table(
                          columnWidths: const {
                            0: FlexColumnWidth(2),
                            1: FlexColumnWidth(3),
                          },
                          children: [
                            for (final spec in product.specifications)
                              TableRow(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: Space.xs,
                                    ),
                                    child: Text(
                                      spec.name,
                                      style: TextStyle(
                                        color: context.colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: Space.xs,
                                    ),
                                    child: Text(spec.label),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    if (product.tags.isNotEmpty) ...[
                      const SizedBox(height: Space.md),
                      Wrap(
                        spacing: Space.sm,
                        children: [
                          for (final tag in product.tags)
                            Chip(label: Text(tag)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: Space.xs),
    child: Row(
      children: [
        Icon(icon, size: 20, color: context.colors.primary),
        const SizedBox(width: Space.md),
        Expanded(child: Text(text)),
      ],
    ),
  );
}
