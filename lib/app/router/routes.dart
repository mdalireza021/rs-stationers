/// Every path in the app. Navigate with these instead of string literals.
abstract final class Routes {
  static const splash = '/splash';
  static const home = '/';
  static const categories = '/categories';
  static const cart = '/cart';
  static const wishlist = '/wishlist';
  static const account = '/account';
  static const search = '/search';
  static const checkout = '/checkout';
  static const orderPlaced = '/order-placed';
  static const orders = '/orders';
  static const profile = '/profile';
  static const changePassword = '/change-password';
  static const addresses = '/addresses';
  static const newAddress = '/addresses/new';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  static String address(int id) => '/addresses/$id';
  static String order(int id) => '/orders/$id';
  static String product(String slug) => '/product/${Uri.encodeComponent(slug)}';
  static String category(String slug) =>
      '/category/${Uri.encodeComponent(slug)}';
  static String brand(int id) => '/brand/$id';
  static String page(String seName) => '/page/${Uri.encodeComponent(seName)}';
}
