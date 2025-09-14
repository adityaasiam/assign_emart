// lib/data/datasources/local_datasource.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_model.dart';
import '../models/wishlist_model.dart';

abstract class LocalDataSource {
  // User caching
  Future<void> cacheUser(String userJson);
  Future<String?> getCachedUser();
  Future<void> clearUser();

  // Cart caching
  Future<void> cacheCart(CartModel cart);
  Future<CartModel?> getCachedCart();
  Future<void> clearCart();

  // Wishlist caching
  Future<void> cacheWishlist(WishlistModel wishlist);
  Future<WishlistModel?> getCachedWishlist();
  Future<void> clearWishlist();
}

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl({required this.sharedPreferences});

  static const _userKey = 'cached_user';
  static const _cartKey = 'cached_cart';
  static const _wishlistKey = 'cached_wishlist';

  @override
  Future<void> cacheUser(String userJson) async {
    await sharedPreferences.setString(_userKey, userJson);
  }

  @override
  Future<String?> getCachedUser() async {
    return sharedPreferences.getString(_userKey);
  }

  @override
  Future<void> clearUser() async {
    await sharedPreferences.remove(_userKey);
  }

  @override
  Future<void> cacheCart(CartModel cart) async {
    final json = jsonEncode(cart.toJson());
    await sharedPreferences.setString(_cartKey, json);
  }

  @override
  Future<CartModel?> getCachedCart() async {
    final jsonString = sharedPreferences.getString(_cartKey);
    if (jsonString == null) return null;
    final Map<String, dynamic> map = jsonDecode(jsonString);
    return CartModel.fromJson(map);
  }

  @override
  Future<void> clearCart() async {
    await sharedPreferences.remove(_cartKey);
  }

  @override
  Future<void> cacheWishlist(WishlistModel wishlist) async {
    final json = jsonEncode(wishlist.toJson());
    await sharedPreferences.setString(_wishlistKey, json);
  }

  @override
  Future<WishlistModel?> getCachedWishlist() async {
    final s = sharedPreferences.getString(_wishlistKey);
    if (s == null) return null;
    final Map<String, dynamic> map = jsonDecode(s);
    return WishlistModel.fromJson(map);
  }

  @override
  Future<void> clearWishlist() async {
    await sharedPreferences.remove(_wishlistKey);
  }
}


