import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../cart/presentation/providers/quick_cart_providers.dart';
import '../../domain/entities/listing_query.dart';
import '../providers/listing_providers.dart';
import 'filter_sheet.dart';
import 'product_grid.dart';

/// Sort and filter bar over an endlessly scrolling product grid.
class ListingView extends ConsumerWidget {
  const ListingView({super.key, required this.source});

  final ListingSource source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = listingControllerProvider(source);
    final queryProvider = listingQueryControllerProvider(source);
    final value = ref.watch(provider);
    final query = ref.watch(queryProvider);

    return AsyncView(
      value: value,
      // The old results stay while a new sort or filter loads.
      keepDataOnReload: true,
      onRetry: () => ref.invalidate(provider),
      loading: const CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
          SliverProductGridSkeleton(),
        ],
      ),
      data: (state) {
        final listing = state.listing;
        final filters = listing.filters;
        final total = listing.products.totalItems;
        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.axis == Axis.vertical &&
                notification.metrics.extentAfter < 600 &&
                state.loadMoreError == null) {
              ref.read(provider.notifier).loadMore();
            }
            return false;
          },
          child: RefreshIndicator(
            onRefresh: () async {
              ref.read(quickCartControllerProvider.notifier).reload();
              ref.invalidate(provider);
              try {
                await ref.read(provider.future);
              } catch (_) {
                // The error view explains it.
              }
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (value.isLoading)
                  const SliverToBoxAdapter(child: LinearProgressIndicator()),
                if (listing.breadcrumb.length > 1)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        Space.lg,
                        Space.sm,
                        Space.lg,
                        0,
                      ),
                      child: Text(
                        listing.breadcrumb.map((c) => c.name).join('  ›  '),
                        style: context.texts.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                if (listing.subCategories.isNotEmpty)
                  SliverToBoxAdapter(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Space.lg,
                        vertical: Space.sm,
                      ),
                      child: Row(
                        spacing: Space.sm,
                        children: [
                          for (final sub in listing.subCategories)
                            ActionChip(
                              label: Text(sub.name),
                              onPressed: () =>
                                  context.push(Routes.category(sub.id)),
                            ),
                        ],
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            total == 1 ? '1 product' : '$total products',
                            style: context.texts.labelLarge,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            final sort = await showSortSheet(
                              context,
                              query.sort,
                            );
                            if (sort != null) {
                              ref
                                  .read(queryProvider.notifier)
                                  .apply(query.copyWith(sort: sort));
                            }
                          },
                          icon: const Icon(Icons.swap_vert),
                          label: const Text('Sort'),
                        ),
                        if (filters != null)
                          TextButton.icon(
                            onPressed: () async {
                              final next = await showFilterSheet(
                                context,
                                filters: filters,
                                query: query,
                              );
                              if (next != null) {
                                ref.read(queryProvider.notifier).apply(next);
                              }
                            },
                            icon: const Icon(Icons.tune),
                            label: Text(
                              query.filterCount == 0
                                  ? 'Filter'
                                  : 'Filter (${query.filterCount})',
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (state.items.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyView(
                      icon: Icons.search_off,
                      title: 'No products found',
                      message: query.filterCount > 0
                          ? 'Try removing some filters.'
                          : null,
                      action: query.filterCount > 0
                          ? OutlinedButton(
                              onPressed: () => ref
                                  .read(queryProvider.notifier)
                                  .apply(ListingQuery(sort: query.sort)),
                              child: const Text('Clear filters'),
                            )
                          : null,
                    ),
                  )
                else
                  SliverProductGrid(
                    products: state.items,
                    onTap: (product) =>
                        context.push(Routes.product(product.id)),
                    onUnavailable: () => ref.invalidate(provider),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(Space.xl),
                    child: state.loadingMore
                        ? const LoadingView()
                        : state.loadMoreError != null
                        ? Center(
                            child: TextButton.icon(
                              onPressed: () =>
                                  ref.read(provider.notifier).loadMore(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Could not load more. Retry'),
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
