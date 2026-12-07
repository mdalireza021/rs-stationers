import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../cart/presentation/widgets/add_to_cart_bar.dart';
import '../../../wishlist/presentation/widgets/wishlist_button.dart';
import '../providers/product_providers.dart';
import '../widgets/attribute_picker.dart';
import '../widgets/product_gallery.dart';

class ProductPage extends ConsumerWidget {
  const ProductPage({super.key, required this.productId});

  final int? productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = productId;
    if (id == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyView(title: 'Product not found'),
      );
    }
    final provider = productControllerProvider(id);
    final value = ref.watch(provider);
    final state = value.value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product details'),
        actions: [if (state != null) WishlistButton(state: state)],
      ),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(provider),
        data: (state) => _ProductBody(state: state),
      ),
      bottomNavigationBar: state == null ? null : AddToCartBar(state: state),
    );
  }
}

class _ProductBody extends ConsumerWidget {
  const _ProductBody({required this.state});

  final ProductViewState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = state.product;
    final offer = state.offer;
    final controller = ref.read(productControllerProvider(product.id).notifier);
    final pictures = product.pictureModels.isNotEmpty
        ? product.pictureModels
        : [?offer.defaultPictureModel];
    final discount = offer.discount?.round() ?? 0;
    final description = product.fullDescription;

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
              ProductGallery(
                pictures: pictures,
                selectedId: offer.defaultPictureModel?.id,
              ),
              if (state.updating) const LinearProgressIndicator(),
              Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (product.manufacturers.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Wrap(
                          children: [
                            for (final brand in product.manufacturers)
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.only(
                                    right: Space.md,
                                  ),
                                ),
                                onPressed: () =>
                                    context.push(Routes.brand(brand.id)),
                                child: Text(brand.name),
                              ),
                          ],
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
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: Space.md,
                      children: [
                        Text(
                          offer.formattedPrice ?? '',
                          style: context.texts.headlineSmall?.copyWith(
                            color: context.colors.primary,
                          ),
                        ),
                        if (offer.hasOldPrice)
                          Text(
                            offer.formattedOldPrice ?? '',
                            style: context.texts.titleMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        if (discount > 0)
                          Chip(
                            label: Text('Save $discount%'),
                            backgroundColor: context.store.offer,
                            labelStyle: TextStyle(color: context.store.onOffer),
                            side: BorderSide.none,
                          ),
                      ],
                    ),
                    const SizedBox(height: Space.sm),
                    Text(
                      offer.stockAvailability ??
                          (offer.isAvailable ? 'In stock' : 'Out of stock'),
                      style: context.texts.labelLarge?.copyWith(
                        color: offer.isAvailable
                            ? context.store.success
                            : context.colors.error,
                      ),
                    ),
                    if (offer.sku != null)
                      Text(
                        'SKU: ${offer.sku}',
                        style: context.texts.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    if (state.offerError != null) ...[
                      const SizedBox(height: Space.md),
                      NoticeBanner(message: state.offerError!.message),
                      TextButton(
                        onPressed: controller.reprice,
                        child: const Text('Update price'),
                      ),
                    ],
                    for (final attribute in product.attributes) ...[
                      const SizedBox(height: Space.xl),
                      AttributePicker(
                        attribute: attribute,
                        selected: state.selected[attribute.id] ?? const {},
                        missing: offer.missingAttributeIds.contains(
                          attribute.id,
                        ),
                        onSelect: (value) =>
                            controller.select(attribute, value),
                      ),
                    ],
                    section(
                      'Delivery and returns',
                      Column(
                        children: [
                          if (product.isFreeShipping)
                            const _InfoRow(
                              icon: Icons.local_shipping_outlined,
                              text: 'Free delivery',
                            ),
                          if (product.deliveryDate != null)
                            _InfoRow(
                              icon: Icons.schedule,
                              text: 'Delivery in ${product.deliveryDate}',
                            ),
                          if (product.returnPolicy != null)
                            _InfoRow(
                              icon: Icons.assignment_return_outlined,
                              text: product.returnPolicy!,
                            ),
                          const _InfoRow(
                            icon: Icons.payments_outlined,
                            text: 'Cash on delivery',
                          ),
                        ],
                      ),
                    ),
                    if (description != null && description.isNotEmpty)
                      section('Description', HtmlWidget(description)),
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
                                    child: Text(spec.value),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    if (product.productTags.isNotEmpty) ...[
                      const SizedBox(height: Space.md),
                      Wrap(
                        spacing: Space.sm,
                        children: [
                          for (final tag in product.productTags)
                            Chip(label: Text(tag.name)),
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
