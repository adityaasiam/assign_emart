// lib/domain/repositories/wishlist_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/wishlist.dart';
import '../entities/product.dart';
import '../../core/errors/failures.dart';


abstract class WishlistRepository {
  Future<Either<Failure, Wishlist>> getWishlist();
  Future<Either<Failure, Wishlist>> addToWishlist(Product product);
  Future<Either<Failure, Wishlist>> removeFromWishlist(int productId);
  Future<Either<Failure, void>> clearWishlist();
}
