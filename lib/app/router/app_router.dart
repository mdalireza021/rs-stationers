import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/widgets/state_views.dart';
import '../../features/account/presentation/pages/account_page.dart';
import '../../features/account/presentation/pages/change_password_page.dart';
import '../../features/account/presentation/pages/profile_page.dart';
import '../../features/account/presentation/pages/topic_page.dart';
import '../../features/addresses/presentation/pages/address_book_page.dart';
import '../../features/addresses/presentation/pages/address_edit_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/domain/entities/listing_query.dart';
import '../../features/catalog/presentation/pages/categories_page.dart';
import '../../features/catalog/presentation/pages/listing_page.dart';
import '../../features/catalog/presentation/pages/search_page.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/checkout/presentation/pages/order_placed_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/orders/presentation/pages/order_history_page.dart';
import '../../features/product/presentation/pages/product_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/wishlist/presentation/pages/wishlist_page.dart';
import 'main_shell.dart';
import 'routes.dart';
import '../../core/l10n/l10n.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: Routes.splash,
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: EmptyView(title: context.tr(StringKeys.commonPageNotFound)),
    ),
    routes: [
      _page(Routes.splash, const SplashPage()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(shell: shell),
        branches: [
          _tab(Routes.home, const HomePage()),
          _tab(Routes.categories, const CategoriesPage()),
          _tab(Routes.cart, const CartPage()),
          _tab(Routes.wishlist, const WishlistPage()),
          _tab(Routes.account, const AccountPage()),
        ],
      ),
      // Full-screen pages, opened over the tabs from anywhere.
      GoRoute(
        path: Routes.search,
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: '/product/:slug',
        builder: (context, state) =>
            ProductPage(slug: state.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/category/:slug',
        builder: (context, state) => ListingPage(
          source: ListingSource.category(state.pathParameters['slug']!),
        ),
      ),
      GoRoute(
        path: '/brand/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          return ListingPage(
            source: id == null ? null : ListingSource.brand(id),
          );
        },
      ),
      _page(Routes.profile, const ProfilePage()),
      _page(Routes.changePassword, const ChangePasswordPage()),
      GoRoute(
        path: '/page/:seName',
        builder: (context, state) =>
            TopicPage(seName: state.pathParameters['seName']!),
      ),
      _page(Routes.checkout, const CheckoutPage()),
      _page(Routes.orders, const OrderHistoryPage()),
      GoRoute(
        path: '/orders/:id',
        builder: (context, state) => OrderDetailsPage(
          orderId: int.tryParse(state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: Routes.orderPlaced,
        builder: (context, state) {
          final extra = state.extra;
          return OrderPlacedPage(order: extra is Order ? extra : null);
        },
      ),
      _page(Routes.addresses, const AddressBookPage()),
      _page(Routes.newAddress, const AddressEditPage()),
      GoRoute(
        path: '/addresses/:id',
        builder: (context, state) => AddressEditPage(
          addressId: int.tryParse(state.pathParameters['id'] ?? ''),
        ),
      ),
      _page(Routes.login, const LoginPage()),
      _page(Routes.register, const RegisterPage()),
      _page(Routes.forgotPassword, const ForgotPasswordPage()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

GoRoute _page(String path, Widget page) =>
    GoRoute(path: path, builder: (context, state) => page);

StatefulShellBranch _tab(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => page)],
);
