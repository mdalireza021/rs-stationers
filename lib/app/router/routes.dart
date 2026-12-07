/// Every path in the app. Navigate with these instead of string literals.
abstract final class Routes {
  static const home = '/';
  static const categories = '/categories';
  static const cart = '/cart';
  static const wishlist = '/wishlist';
  static const account = '/account';
  static const search = '/search';
  static const checkout = '/checkout';

  static String product(int id) => '/product/$id';
  static String category(int id) => '/category/$id';
  static String brand(int id) => '/brand/$id';
  static String page(String seName) => '/page/${Uri.encodeComponent(seName)}';
}
