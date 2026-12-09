/// Every API path in the app, relative to `Env.apiBaseUrl`.
abstract final class Endpoints {
  // App start
  static const appStart = '/appstart';

  // Home
  static const appLandingSettings = '/home/applandingsettings';
  static const sliders = '/home/sliders';
  static const featuredProducts = '/home/featuredproducts';

  // Customer
  static const login = '/customer/login';
  static const register = '/customer/register';
  static const logout = '/customer/logout';
  static const passwordRecovery = '/customer/passwordrecovery';
  static const customerInfo = '/customer/info';
  static const changePassword = '/customer/changepassword';

  // Addresses and directory
  static const addresses = '/customer/addresses';
  static String address(int id) => '$addresses/$id';
  static const addressForm = '/directory/addressform';
  static const areas = '/district/getareasbydistrictid';

  // Catalog
  static const categories = '/catalog/categories';
  static const manufacturers = '/catalog/manufacturers';
  static const search = '/catalog/search';
  static String categoryProducts(int id) => '/catalog/category/$id/products';
  static String manufacturerProducts(int id) =>
      '/catalog/manufacturer/$id/products';

  // Product
  static String product(int id) => '/product/$id';
  static String attributeChange(int id) => '${product(id)}/attributechange';

  // Cart
  static const cart = '/shoppingcart';
  static const cartItems = '$cart/items';
  static const cartProducts = '$cart/products';
  static String cartProduct(int productId) => '$cartProducts/$productId';
  static String cartItem(String id) => '$cartItems/${Uri.encodeComponent(id)}';
  static String moveToWishlist(String id) => '${cartItem(id)}/movetowishlist';
  static const applyCoupon = '$cart/applycoupon';
  static String coupon(String code) =>
      '$cart/coupon/${Uri.encodeComponent(code)}';
  static const estimateShipping = '$cart/estimateshipping';

  // Checkout
  static const checkoutSummary = '/checkout/summary';
  static const checkoutConfirm = '/checkout/confirm';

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
