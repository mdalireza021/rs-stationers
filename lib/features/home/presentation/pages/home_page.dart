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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rs Stationers'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.md),
            child: _SearchButton(onTap: () => context.push(Routes.search)),
          ),
        ),
      ),
      body: featured.hasError && !featured.isLoading
          ? ErrorView(error: featured.error!, onRetry: refresh)
          : RefreshIndicator(
              onRefresh: refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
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
                        title: 'Shop by category',
                        actionLabel: 'See all',
                        onAction: () => context.go(Routes.categories),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: _CategoryStrip(categories: highlighted),
                    ),
                  ],
                  if (settings?.showFeaturedProducts ?? true) ...[
                    const SliverToBoxAdapter(
                      child: SectionHeader(title: 'Featured products'),
                    ),
                    featured.when(
                      loading: () => const SliverProductGridSkeleton(),
                      error: (_, _) => const SliverProductGridSkeleton(),
                      data: (products) => products.isEmpty
                          ? const SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.all(Space.lg),
                                child: Text('New products are on the way.'),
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
                  const SliverToBoxAdapter(child: SizedBox(height: Space.xl)),
                ],
              ),
            ),
    );
  }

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

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: Theme.of(context).cardTheme.color,
        shape: StadiumBorder(
          side: BorderSide(color: context.colors.outlineVariant),
        ),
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
                    'Search products',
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
