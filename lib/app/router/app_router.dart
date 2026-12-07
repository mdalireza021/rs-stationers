import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/widgets/state_views.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import 'main_shell.dart';
import 'routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: Routes.home,
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: const EmptyView(message: 'Page not found'),
    ),
    routes: [
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(shell: shell),
        branches: [
          _branch(Routes.home, const HomePage()),
          _branch(
            Routes.products,
            const ProductListPage(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    ProductDetailPage(productId: state.pathParameters['id']!),
              ),
            ],
          ),
          _branch(Routes.cart, const CartPage()),
          _branch(Routes.orders, const OrdersPage()),
          _branch(Routes.profile, const ProfilePage()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

StatefulShellBranch _branch(
  String path,
  Widget page, {
  List<RouteBase> routes = const [],
}) {
  return StatefulShellBranch(
    routes: [
      GoRoute(path: path, builder: (context, state) => page, routes: routes),
    ],
  );
}
