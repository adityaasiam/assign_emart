// lib/data/datasources/remote_datasource.dart
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import '../models/cart_model.dart';
import '../models/wishlist_model.dart';

abstract class RemoteDataSource {
  // Auth
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register(String email, String password);

  // Products (example signatures - adapt as needed)
  Future<Map<String, dynamic>> fetchProducts({int limit = 20, int skip = 0});
  Future<Map<String, dynamic>> fetchProductById(int id);

  // Cart remote sync (optional)
  Future<void> syncCart(CartModel cart);
  Future<CartModel> getRemoteCart();

  // Wishlist remote sync (optional)
  Future<void> syncWishlist(WishlistModel wishlist);
  Future<WishlistModel> getRemoteWishlist();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final FirebaseFirestore firestore;
  final http.Client httpClient;

  RemoteDataSourceImpl({required this.firestore, required this.httpClient});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Placeholder — implement your API / firebase auth call
    // For now return an example map
    return {'id': 'user123', 'email': email};
  }

  @override
  Future<Map<String, dynamic>> register(String email, String password) async {
    // Placeholder
    return {'id': 'user123', 'email': email};
  }

  @override
  Future<Map<String, dynamic>> fetchProducts({int limit = 20, int skip = 0}) async {
    // Placeholder: call your API or Firestore
    return {'products': [], 'total': 0};
  }

  @override
  Future<Map<String, dynamic>> fetchProductById(int id) async {
    return {'product': null};
  }

  @override
  Future<void> syncCart(CartModel cart) async {
    // Optional: implement remote sync
    return;
  }

  @override
  Future<CartModel> getRemoteCart() async {
    // Placeholder
    return CartModel(items: []);
  }

  @override
  Future<void> syncWishlist(WishlistModel wishlist) async {
    return;
  }

  @override
  Future<WishlistModel> getRemoteWishlist() async {
    return WishlistModel(items: []);
  }
}
