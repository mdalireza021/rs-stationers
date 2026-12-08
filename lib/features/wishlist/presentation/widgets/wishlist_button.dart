import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../product/presentation/providers/product_providers.dart';
import '../providers/wishlist_providers.dart';

/// The heart on the product page, for the options currently chosen.
class WishlistButton extends ConsumerStatefulWidget {
  const WishlistButton({super.key, required this.state});

  final ProductViewState state;

  @override
  ConsumerState<WishlistButton> createState() => _WishlistButtonState();
}

class _WishlistButtonState extends ConsumerState<WishlistButton> {
  var _busy = false;

  Future<void> _toggle(String? lineId) async {
    final state = widget.state;
    final controller = ref.read(wishlistControllerProvider.notifier);
    final router = GoRouter.of(context);
    setState(() => _busy = true);
    try {
      if (lineId != null) {
        await controller.remove(lineId);
        if (mounted) showMessage(context, 'Removed from your wishlist');
      } else {
        await controller.add(state.product.id, state.quantity, state.selection);
        if (!mounted) return;
        showMessage(
          context,
          'Saved to your wishlist',
          action: SnackBarAction(
            label: 'View',
            onPressed: () => router.go(Routes.wishlist),
          ),
        );
      }
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(wishlistOnProvider) ||
        !widget.state.product.wishlistEnabled) {
      return const SizedBox.shrink();
    }
    final line = ref
        .watch(wishlistControllerProvider)
        .current
        ?.find(widget.state.product.id, widget.state.selection);
    return IconButton(
      tooltip: line == null ? 'Add to wishlist' : 'Remove from wishlist',
      onPressed: _busy ? null : () => _toggle(line?.id),
      icon: Icon(
        line == null ? Icons.favorite_border : Icons.favorite,
        color: line == null ? null : context.colors.error,
      ),
    );
  }
}
