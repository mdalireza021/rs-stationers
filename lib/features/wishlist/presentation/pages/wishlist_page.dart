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
import '../../../../core/l10n/l10n.dart';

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
        appBar: AppBar(title: Text(context.tr(StringKeys.navWishlist))),
        body: EmptyView(
          icon: Icons.favorite_border,
          title: context.tr(StringKeys.wishlistOff),
          message: context.tr(StringKeys.commonStoreSwitchedOff),
        ),
      );
    }
    final cartOn = ref.watch(cartOnProvider);
    final controller = ref.read(wishlistControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(StringKeys.navWishlist))),
      body: AsyncView(
        value: ref.watch(wishlistControllerProvider),
        onRetry: () => ref.invalidate(wishlistControllerProvider),
        loading: const ListSkeleton(rows: 4, rowHeight: 120),
        data: (wishlist) => RefreshIndicator(
          onRefresh: ref.read(wishlistControllerProvider.notifier).reload,
          child: wishlist.items.isEmpty
              ? EmptyView(
                  icon: Icons.favorite_border,
                  title: context.tr(StringKeys.wishlistEmptyTitle),
                  message: context.tr(StringKeys.wishlistEmptyMessage),
                  action: FilledButton(
                    onPressed: () => context.go(Routes.home),
                    child: Text(context.tr(StringKeys.wishlistBrowseProducts)),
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
                                context.tr(StringKeys.commonOutOfStock),
                                style: context.texts.labelLarge?.copyWith(
                                  color: context.colors.error,
                                ),
                              ),
                            const Spacer(),
                            IconButton(
                              tooltip: context.tr(
                                StringKeys.wishlistRemoveNamed,
                                {'name': item.productName},
                              ),
                              onPressed: busy
                                  ? null
                                  : () => _change(
                                      item.id,
                                      () => controller.remove(item.id),
                                      context.tr(StringKeys.wishlistRemoved),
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
                                        context.tr(
                                          StringKeys.wishlistMovedToCart,
                                        ),
                                      ),
                                icon: const Icon(Icons.add_shopping_cart),
                                label: Text(
                                  context.tr(StringKeys.wishlistMoveToCart),
                                ),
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
