import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/widgets/store_html.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/layout.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../cart/presentation/widgets/add_to_cart_bar.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../domain/entities/product_details.dart';
import '../providers/product_providers.dart';
import '../widgets/attribute_picker.dart';
import '../widgets/product_gallery.dart';
import '../../../../core/l10n/l10n.dart';

/// One product. The whole page scrolls, app bar included; the add to cart bar
/// stays at the bottom.
class ProductPage extends ConsumerWidget {
  const ProductPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = productControllerProvider(slug);
    final value = ref.watch(provider);
    final state = value.value;
    // What AsyncView would draw as data: kept while it refreshes, but a retry
    // after an error shows progress again.
    final shown = value.when(
      skipLoadingOnRefresh: !value.hasError,
      loading: () => null,
      error: (_, _) => null,
      data: (data) => data,
    );
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const _StoreAppBar(),
          if (shown != null)
            ..._ProductSlivers.build(context, ref, state: shown, slug: slug)
          else
            SliverFillRemaining(
              child: AsyncView(
                value: value,
                onRetry: () => ref.invalidate(provider),
                // Data is drawn as slivers above.
                data: (_) => const SizedBox.shrink(),
              ),
            ),
        ],
      ),
      bottomNavigationBar: state == null
          ? null
          : AddToCartBar(state: state, slug: slug),
    );
  }
}

/// Scrolls away with the page and snaps back on the way up.
class _StoreAppBar extends ConsumerWidget {
  const _StoreAppBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showCart = ref.watch(cartOnProvider);
    final inCart = showCart ? ref.watch(cartCountProvider) : 0;
    return SliverAppBar(
      floating: true,
      snap: true,
      titleSpacing: 0,
      title: Text(
        context.tr(StringKeys.appName),
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        style: context.texts.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: context.colors.primary,
        ),
      ),
      actions: [
        if (showCart)
          IconButton(
            tooltip: context.tr(StringKeys.navCart),
            onPressed: () => context.go(Routes.cart),
            icon: Badge(
              isLabelVisible: inCart > 0,
              label: Text(inCart > 99 ? '99+' : '$inCart'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        const SizedBox(width: Space.xs),
      ],
    );
  }
}

abstract final class _ProductSlivers {
  static List<Widget> build(
    BuildContext context,
    WidgetRef ref, {
    required ProductViewState state,
    required String slug,
  }) {
    final product = state.product;
    final variant = state.variant;
    final controller = ref.read(productControllerProvider(slug).notifier);
    final pictures = (variant?.images.isNotEmpty ?? false)
        ? variant!.images
        : product.images;
    final description = product.description;

    Widget block(Widget child, {double top = Space.lg}) => SliverToBoxAdapter(
      child: ContentWidth(
        child: Padding(
          padding: EdgeInsets.fromLTRB(Space.lg, top, Space.lg, 0),
          child: child,
        ),
      ),
    );

    return [
      block(
        Semantics(
          header: true,
          child: Text(
            context.tr(StringKeys.productDetails),
            style: context.texts.labelLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
              letterSpacing: 0.4,
            ),
          ),
        ),
        top: Space.xs,
      ),
      // A variant with its own pictures starts at its first.
      block(
        ProductGallery(
          key: ValueKey(pictures.firstOrNull?.url),
          pictures: pictures,
        ),
        top: Space.md,
      ),
      block(
        _TitleBlock(product: product, variant: variant),
        top: Space.xl,
      ),
      block(_PriceCard(variant: variant)),
      if (product.options.isNotEmpty)
        block(
          _SectionCard(
            title: context.tr(StringKeys.productChooseOptions),
            icon: Icons.tune_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, option) in product.options.indexed) ...[
                  if (index > 0) const SizedBox(height: Space.lg),
                  AttributePicker(
                    option: option,
                    selected: state.selected[option.attributeId],
                    available: (id) =>
                        product.variants.any((v) => v.optionIds.contains(id)),
                    onSelect: (id) => controller.select(option.attributeId, id),
                  ),
                ],
              ],
            ),
          ),
        ),
      block(_Benefits(product: product)),
      if (description != null && description.isNotEmpty)
        block(
          _SectionCard(
            title: context.tr(StringKeys.productDescription),
            icon: Icons.notes_rounded,
            child: _Expandable(child: StoreHtml(description)),
          ),
        ),
      if (product.specifications.isNotEmpty)
        block(
          _SectionCard(
            title: context.tr(StringKeys.productSpecifications),
            icon: Icons.list_alt_rounded,
            child: _Specifications(specs: product.specifications),
          ),
        ),
      if (product.tags.isNotEmpty)
        block(
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              for (final tag in product.tags)
                Chip(
                  label: Text('#$tag'),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide(color: context.colors.outlineVariant),
                  backgroundColor: Colors.transparent,
                ),
            ],
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: Space.xxl)),
    ];
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock({required this.product, required this.variant});

  final ProductDetails product;
  final ProductVariant? variant;

  @override
  Widget build(BuildContext context) {
    final brand = product.brand;
    final variant = this.variant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (brand != null || variant != null) ...[
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (brand != null)
                ActionChip(
                  avatar: Icon(
                    Icons.verified_outlined,
                    size: 16,
                    color: context.colors.primary,
                  ),
                  label: Text(brand.name),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: context.colors.primaryContainer.withValues(
                    alpha: 0.45,
                  ),
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                  onPressed: () => context.push(Routes.brand(brand.brandId)),
                ),
              if (variant != null) _StockPill(variant: variant),
            ],
          ),
          const SizedBox(height: Space.md),
        ],
        Text(
          product.name,
          style: context.texts.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
        ),
        if (product.shortDescription != null) ...[
          const SizedBox(height: Space.sm),
          Text(
            product.shortDescription!,
            style: context.texts.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }
}

class _StockPill extends StatelessWidget {
  const _StockPill({required this.variant});

  final ProductVariant variant;

  @override
  Widget build(BuildContext context) {
    final store = context.store;
    final (background, foreground, icon) = switch (variant.availability) {
      'OUT_OF_STOCK' => (
        context.colors.errorContainer,
        context.colors.onErrorContainer,
        Icons.block_rounded,
      ),
      'BACKORDER' => (
        store.warningContainer,
        store.warning,
        Icons.schedule_rounded,
      ),
      _ => (store.successContainer, store.success, Icons.check_circle_rounded),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: foreground),
            const SizedBox(width: Space.xs),
            Text(
              variant.availabilityLabel,
              style: context.texts.labelMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({required this.variant});

  final ProductVariant? variant;

  @override
  Widget build(BuildContext context) {
    final variant = this.variant;
    final radius = BorderRadius.circular(Corner.lg);
    if (variant == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerHigh,
          borderRadius: radius,
        ),
        child: Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: context.colors.onSurfaceVariant),
              const SizedBox(width: Space.md),
              Expanded(child: Text(context.tr(StringKeys.productCannotBuy))),
            ],
          ),
        ),
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.colors.primaryContainer.withValues(alpha: 0.55),
            context.colors.surfaceContainerLow,
          ],
        ),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              spacing: Space.md,
              runSpacing: Space.xs,
              children: [
                Text(
                  variant.priceLabel,
                  style: context.texts.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: context.colors.primary,
                  ),
                ),
                if (variant.onSale)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      variant.regularPriceLabel,
                      style: context.texts.titleMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ),
              ],
            ),
            if (variant.onSale || variant.sku.isNotEmpty) ...[
              const SizedBox(height: Space.sm),
              Row(
                children: [
                  if (variant.onSale)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: context.store.offer,
                        borderRadius: BorderRadius.circular(Corner.sm),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Space.sm,
                          vertical: 2,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.local_offer_rounded,
                              size: 14,
                              color: context.store.onOffer,
                            ),
                            const SizedBox(width: Space.xs),
                            Text(
                              context.tr(StringKeys.productSale),
                              style: context.texts.labelMedium?.copyWith(
                                color: context.store.onOffer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const Spacer(),
                  if (variant.sku.isNotEmpty)
                    Flexible(
                      flex: 4,
                      child: Text(
                        context.tr(StringKeys.productSku, {'sku': variant.sku}),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Delivery and payment, as small tiles side by side.
class _Benefits extends StatelessWidget {
  const _Benefits({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      if (product.isFreeShipping)
        _BenefitTile(
          icon: Icons.local_shipping_outlined,
          title: context.tr(StringKeys.commonFreeDelivery),
        ),
      if (product.deliveryEstimate != null)
        _BenefitTile(icon: Icons.schedule, title: product.deliveryEstimate!),
      _BenefitTile(
        icon: Icons.payments_outlined,
        title: context.tr(StringKeys.commonCashOnDelivery),
      ),
    ];
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, tile) in tiles.indexed) ...[
            if (index > 0) const SizedBox(width: Space.sm),
            Expanded(child: tile),
          ],
        ],
      ),
    );
  }
}

class _BenefitTile extends StatelessWidget {
  const _BenefitTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(Corner.md),
      border: Border.all(color: context.colors.outlineVariant),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.sm,
        vertical: Space.md,
      ),
      child: Column(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(Space.sm),
              child: Icon(
                icon,
                size: 20,
                color: context.colors.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: Space.sm),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.texts.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: context.colors.primary),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: context.texts.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.md),
          child,
        ],
      ),
    ),
  );
}

/// Shows the start of long content with a fade and "Read more".
class _Expandable extends StatefulWidget {
  const _Expandable({required this.child});

  final Widget child;

  @override
  State<_Expandable> createState() => _ExpandableState();
}

class _ExpandableState extends State<_Expandable> {
  static const _collapsedHeight = 220.0;

  var _expanded = false;
  var _overflows = false;
  final _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final box = _key.currentContext?.findRenderObject() as RenderBox?;
    final overflows = (box?.size.height ?? 0) > _collapsedHeight + 24;
    if (overflows != _overflows) setState(() => _overflows = overflows);
  }

  @override
  Widget build(BuildContext context) {
    final content = KeyedSubtree(key: _key, child: widget.child);
    final surface = Theme.of(context).cardTheme.color ?? context.colors.surface;
    final collapsed = _overflows && !_expanded;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: collapsed
              ? SizedBox(
                  height: _collapsedHeight,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRect(
                          child: OverflowBox(
                            alignment: Alignment.topCenter,
                            maxHeight: double.infinity,
                            child: content,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 64,
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [surface.withValues(alpha: 0), surface],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : content,
        ),
        if (_overflows)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: Space.sm),
              ),
              onPressed: () => setState(() => _expanded = !_expanded),
              icon: Icon(
                _expanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
              ),
              label: Text(
                _expanded
                    ? context.tr(StringKeys.productShowLess)
                    : context.tr(StringKeys.productReadMore),
              ),
            ),
          ),
      ],
    );
  }
}

class _Specifications extends StatelessWidget {
  const _Specifications({required this.specs});

  final List<Specification> specs;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(Corner.md),
    child: DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.outlineVariant),
        borderRadius: BorderRadius.circular(Corner.md),
      ),
      child: Column(
        children: [
          for (final (index, spec) in specs.indexed)
            ColoredBox(
              color: index.isEven
                  ? context.colors.surfaceContainerLow
                  : Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.md,
                  vertical: Space.md,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        spec.name,
                        style: context.texts.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(
                      flex: 3,
                      child: Text(
                        spec.label,
                        style: context.texts.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
