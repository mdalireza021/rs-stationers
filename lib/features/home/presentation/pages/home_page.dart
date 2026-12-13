import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/open_link.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/presentation/providers/category_providers.dart';
import '../../../catalog/presentation/widgets/product_grid.dart';
import '../../domain/entities/home_slider.dart';
import '../providers/home_providers.dart';
import '../widgets/hero_slider.dart';
import '../../../../core/l10n/l10n.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider).value;
    final slider = ref.watch(homeSliderProvider).value;
    final categories = ref.watch(categoriesProvider).value;
    final featured = ref.watch(featuredProductsProvider);

    final showSlider =
        (settings?.showHomepageSlider ?? true) &&
        slider != null &&
        slider.isEnabled &&
        slider.sliders.isNotEmpty;
    final highlighted = _highlighted(categories ?? const []);

    Future<void> refresh() async {
      ref.read(cartControllerProvider.notifier).reload();
      ref.invalidate(appSettingsProvider);
      ref.invalidate(homeSliderProvider);
      ref.invalidate(categoriesProvider);
      ref.invalidate(featuredProductsProvider);
      try {
        await ref.read(featuredProductsProvider.future);
      } catch (_) {
        // The error view below explains it.
      }
    }

    final media = MediaQuery.of(context);
    final failed = featured.hasError && !featured.isLoading;
    // The header grows with the text size so large text never clips.
    final headerHeight = media.textScaler.scale(48) + Space.xl;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: refresh,
        // Show the spinner under the pinned search bar.
        edgeOffset: media.padding.top + _searchBarHeight,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              toolbarHeight: 0,
              expandedHeight: headerHeight + _searchBarHeight,
              backgroundColor: context.colors.surface,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: Padding(
                  padding: EdgeInsets.only(top: media.padding.top),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: SizedBox(
                      height: headerHeight,
                      child: const ContentWidth(child: _HomeHeader()),
                    ),
                  ),
                ),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(_searchBarHeight),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.lg,
                    0,
                    Space.lg,
                    Space.md,
                  ),
                  child: ContentWidth(
                    child: _SearchButton(
                      onTap: () => context.push(Routes.search),
                    ),
                  ),
                ),
              ),
            ),
            if (failed)
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(error: featured.error!, onRetry: refresh),
              )
            else ...[
              const SliverToBoxAdapter(child: SizedBox(height: Space.sm)),
              if (showSlider)
                SliverToBoxAdapter(
                  child: ContentWidth(
                    child: HeroSlider(
                      slider: slider,
                      onTap: (slide) => _openSlide(context, ref, slide),
                    ),
                  ),
                ),
              if (highlighted.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: context.tr(StringKeys.homeShopByCategory),
                    actionLabel: context.tr(StringKeys.homeSeeAll),
                    onAction: () => context.go(Routes.categories),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _CategoryStrip(categories: highlighted),
                ),
              ],
              if (settings?.showFeaturedProducts ?? true) ...[
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: context.tr(StringKeys.homeFeatured),
                  ),
                ),
                featured.when(
                  loading: () => const SliverProductGridSkeleton(),
                  error: (_, _) => const SliverProductGridSkeleton(),
                  data: (products) => products.isEmpty
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(Space.lg),
                            child: Text(context.tr(StringKeys.homeNoFeatured)),
                          ),
                        )
                      : SliverProductGrid(
                          products: products,
                          onTap: (product) =>
                              context.push(Routes.product(product.slug)),
                          onUnavailable: () =>
                              ref.invalidate(featuredProductsProvider),
                        ),
                ),
              ],
              // Lets the last row scroll clear of the floating navigation.
              SliverToBoxAdapter(
                child: SizedBox(height: Space.xl + media.padding.bottom),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static const _searchBarHeight = 64.0;

  /// The categories the store marked for the home page, or the top level.
  static List<Category> _highlighted(List<Category> tree) {
    Iterable<Category> walk(List<Category> nodes) sync* {
      for (final node in nodes) {
        yield node;
        yield* walk(node.children);
      }
    }

    final marked = walk(tree).where((c) => c.showOnHomepage).toList();
    return marked.isEmpty ? tree : marked;
  }

  static void _openSlide(BuildContext context, WidgetRef ref, Slide slide) {
    if (slide.linkType?.toLowerCase() == 'url') {
      final link = webLink(slide.url);
      if (link != null) {
        openWebLink(context, ref.read(linkOpenerProvider), link);
      }
      return;
    }
    final id = slide.entityId;
    final seName = slide.seName;
    final path = switch (slide.linkType?.toLowerCase()) {
      'product' when seName != null => Routes.product(seName),
      'category' when seName != null => Routes.category(seName),
      'manufacturer' || 'brand' when id != null => Routes.brand(id),
      'topic' when seName != null => Routes.page(seName),
      _ => null,
    };
    if (path != null) context.push(path);
  }
}

class _HomeHeader extends ConsumerWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logoUrl = webLink(ref.watch(appSettingsProvider).value?.logoUrl);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(Corner.sm),
            child: logoUrl == null
                ? const _BundledLogo()
                : CachedNetworkImage(
                    imageUrl: logoUrl.toString(),
                    width: 44,
                    height: 44,
                    fit: BoxFit.contain,
                    // The bundled logo shows while the store's loads or if it
                    // cannot be read.
                    placeholder: (_, _) => const _BundledLogo(),
                    errorWidget: (_, _, _) => const _BundledLogo(),
                  ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(StringKeys.appName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.colors.primary,
                  ),
                ),
                Text(
                  context.tr(StringKeys.homeTagline),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: Space.sm),
          IconButton.filledTonal(
            tooltip: context.tr(StringKeys.navAccount),
            style: IconButton.styleFrom(
              fixedSize: const Size.square(48),
              backgroundColor: context.colors.surfaceContainerHighest,
              foregroundColor: context.colors.onSurface,
              side: BorderSide(color: context.colors.outlineVariant),
            ),
            onPressed: () => context.go(Routes.account),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
    );
  }
}

class _BundledLogo extends StatelessWidget {
  const _BundledLogo();

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/logo.png',
    width: 44,
    height: 44,
    excludeFromSemantics: true,
  );
}

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: context.colors.surfaceContainerHighest,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: SizedBox(
            height: 48,
            child: Row(
              children: [
                const SizedBox(width: Space.lg),
                Icon(Icons.search, color: context.colors.onSurfaceVariant),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    context.tr(StringKeys.commonSearchProducts),
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.bodyLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryStrip extends StatelessWidget {
  const _CategoryStrip({required this.categories});

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80 + MediaQuery.textScalerOf(context).scale(36),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Space.lg),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: Space.md),
        itemBuilder: (context, index) {
          final category = categories[index];
          return InkWell(
            borderRadius: BorderRadius.circular(Corner.md),
            onTap: () => context.push(Routes.category(category.slug)),
            child: SizedBox(
              width: 84,
              child: Column(
                children: [
                  ClipOval(
                    child: SizedBox.square(
                      dimension: 68,
                      child: category.imageUrl == null
                          ? ColoredBox(
                              color: context.colors.primaryContainer,
                              child: Icon(
                                Icons.category_outlined,
                                color: context.colors.onPrimaryContainer,
                              ),
                            )
                          : AppNetworkImage(url: category.imageUrl),
                    ),
                  ),
                  const SizedBox(height: Space.sm),
                  Text(
                    category.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: context.texts.labelMedium,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
