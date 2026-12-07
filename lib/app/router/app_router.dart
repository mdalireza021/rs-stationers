import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/widgets/state_views.dart';
import '../../features/account/presentation/pages/account_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/presentation/pages/categories_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/wishlist/presentation/pages/wishlist_page.dart';
import 'main_shell.dart';
import 'routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: Routes.home,
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: const EmptyView(title: 'Page not found'),
    ),
    routes: [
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
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

StatefulShellBranch _tab(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => page)],
);
