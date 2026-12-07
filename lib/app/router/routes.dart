/// Every path in the app. Navigate with these instead of string literals.
abstract final class Routes {
  static const home = '/';
  static const products = '/products';
  static const cart = '/cart';
  static const orders = '/orders';
  static const profile = '/profile';
  static const login = '/login';

  static String productDetail(String id) =>
      '$products/${Uri.encodeComponent(id)}';
}
