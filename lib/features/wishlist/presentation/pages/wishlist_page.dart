import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../cart/presentation/widgets/line_item_card.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../providers/wishlist_providers.dart';

class WishlistPage extends ConsumerStatefulWidget {
  const WishlistPage({super.key});

  @override
  ConsumerState<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends ConsumerState<WishlistPage> {
  final _busy = <String>{};

  Future<void> _change(
    String id,
    Future<void> Function() action,
    String done,
  ) async {
    setState(() => _busy.add(id));
    try {
      await action();
      if (mounted) showMessage(context, done);
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _busy.remove(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(wishlistOnProvider)) {
      return Scaffold(
        appBar: AppBar(title: const Text('Wishlist')),
        body: const EmptyView(
          icon: Icons.favorite_border,
          title: 'The wishlist is not available',
          message: 'The store has switched it off for now.',
        ),
      );
    }
    final cartOn = ref.watch(cartOnProvider);
    final controller = ref.read(wishlistControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: AsyncView(
        value: ref.watch(wishlistControllerProvider),
        onRetry: () => ref.invalidate(wishlistControllerProvider),
        loading: const ListSkeleton(rows: 4, rowHeight: 120),
        data: (wishlist) => RefreshIndicator(
          onRefresh: ref.read(wishlistControllerProvider.notifier).reload,
          child: wishlist.items.isEmpty
              ? EmptyView(
                  icon: Icons.favorite_border,
                  title: 'Your wishlist is empty',
                  message: 'Tap the heart on a product to save it here.',
                  action: FilledButton(
                    onPressed: () => context.go(Routes.home),
                    child: const Text('Browse products'),
                  ),
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: padWithBottomInset(context, Space.lg),
                  itemCount: wishlist.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: Space.md),
                  itemBuilder: (context, index) {
                    final item = wishlist.items[index];
                    final busy = _busy.contains(item.id);
                    return ContentWidth(
                      child: LineItemCard(
                        key: ValueKey(item.id),
                        item: item,
                        busy: busy,
                        onOpen: switch (item.productSeName) {
                          final slug? => () => context.push(
                            Routes.product(slug),
                          ),
                          null => null,
                        },
                        actions: Row(
                          children: [
                            if (!item.inStock)
                              Text(
                                'Out of stock',
                                style: context.texts.labelLarge?.copyWith(
                                  color: context.colors.error,
                                ),
                              ),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Remove ${item.productName}',
                              onPressed: busy
                                  ? null
                                  : () => _change(
                                      item.id,
                                      () => controller.remove(item.id),
                                      'Removed from your wishlist',
                                    ),
                              icon: const Icon(Icons.delete_outline),
                            ),
                            const SizedBox(width: Space.sm),
                            if (cartOn)
                              FilledButton.tonalIcon(
                                onPressed: busy
                                    ? null
                                    : () => _change(
                                        item.id,
                                        () => controller.moveToCart(item.id),
                                        'Moved to your cart',
                                      ),
                                icon: const Icon(Icons.add_shopping_cart),
                                label: const Text('Move to cart'),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
