/// Application constants
class AppConstants {
  // Firebase Collections
  static const String productsCollection = 'products';
  static const String categoriesCollection = 'categories';
  static const String usersCollection = 'users';
  static const String cartCollection = 'cart';
  static const String wishlistCollection = 'wishlist';

  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String cartKey = 'cart_data';
  static const String wishlistKey = 'wishlist_data';
  static const String themeKey = 'theme_mode';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 1);

  // Error Messages
  static const String networkErrorMessage = 'No internet connection';
  static const String serverErrorMessage = 'Server error occurred';
  static const String unknownErrorMessage = 'An unknown error occurred';
  static const String timeoutErrorMessage = 'Request timeout';

  // Success Messages
  static const String loginSuccessMessage = 'Login successful';
  static const String logoutSuccessMessage = 'Logout successful';
  static const String productAddedToCartMessage = 'Product added to cart';
  static const String productRemovedFromCartMessage = 'Product removed from cart';
  static const String productAddedToWishlistMessage = 'Product added to wishlist';
  static const String productRemovedFromWishlistMessage = 'Product removed from wishlist';
}