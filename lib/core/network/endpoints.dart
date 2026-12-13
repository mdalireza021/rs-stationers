/// Every API path in the app, relative to `Env.apiBaseUrl`.
abstract final class Endpoints {
  // App start
  static const appStart = '/appstart';

  // Languages
  static const languages = '/storefront/languages';
  static const languageResources = '/storefront/language-resources';

  // Home
  static const appLandingSettings = '/home/applandingsettings';
  static const sliders = '/home/sliders';
  static const featuredProducts = '/storefront/collections/featured';

  // Customer
  static const login = '/customer/login';
  static const register = '/customer/register';
  static const logout = '/customer/logout';
  static const passwordRecovery = '/customer/passwordrecovery';
  static const customerInfo = '/customer/info';
  static const changePassword = '/customer/changepassword';
  static const customerAvatar = '/customer/avatar';

  // Addresses and directory
  static const addresses = '/customer/addresses';
  static String address(int id) => '$addresses/$id';
  static const addressForm = '/directory/addressform';
  static const areas = '/district/getareasbydistrictid';

  // Catalog
  static const _store = '/storefront';
  static const categories = '$_store/categories';
  static String category(String slug) =>
      '$categories/${Uri.encodeComponent(slug)}';
  static String categoryProducts(String slug) => '${category(slug)}/products';
  static const brands = '$_store/brands';
  static const products = '$_store/products';
  static String product(String slug) =>
      '$products/${Uri.encodeComponent(slug)}';
  static const filters = '$_store/filters';

  // Cart
  static const cart = '/shoppingcart';
  static const cartItems = '$cart/items';
  static String cartItem(String id) => '$cartItems/${Uri.encodeComponent(id)}';
  static String moveToWishlist(String id) => '${cartItem(id)}/movetowishlist';

  // Checkout
  static const checkoutSummary = '/checkout/summary';
  static const checkoutConfirm = '/checkout/confirm';

  // Coupons
  static const availableCoupons = '$_store/coupons/available';
  static const applyCoupon = '$_store/checkout/apply-coupon';
  static const validateCoupon = '$_store/checkout/validate-coupon';

  /// `GET` checks the applied coupon again, `DELETE` removes it.
  static const appliedCoupon = '$_store/checkout/coupon';

  // Orders
  static const orderHistory = '/order/history';
  static String order(int id) => '/order/$id';
  static String cancelOrder(int id) => '${order(id)}/cancel';
  static String reorder(int id) => '${order(id)}/reorder';
  static String invoice(int id) => '${order(id)}/invoice';

  // Wishlist
  static const wishlist = '/wishlist';
  static const wishlistItems = '$wishlist/items';
  static String wishlistItem(String id) =>
      '$wishlistItems/${Uri.encodeComponent(id)}';
  static String moveToCart(String id) => '${wishlistItem(id)}/movetocart';

  // Topics
  static const topics = '/topics';
  static String topic(String seName) =>
      '$topics/sename/${Uri.encodeComponent(seName)}';
}
