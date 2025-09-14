import 'package:dartz/dartz.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/wishlist.dart';
import '../../domain/entities/wishlist_item.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/wishlist_model.dart';
import '../models/product_model.dart';

/// Wishlist repository implementation
class WishlistRepositoryImpl implements WishlistRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;

  WishlistRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Wishlist>> getWishlist() async {
    try {
      final wishlistModel = await localDataSource.getCachedWishlist();
      if (wishlistModel != null) {
        return Right(wishlistModel.toEntity());
      } else {
        final emptyWishlist = Wishlist(
          items: [],
          lastUpdated: DateTime.now(),
        );
        return Right(emptyWishlist);
      }
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, Wishlist>> addToWishlist(String productId) async {
    try {
      final wishlistResult = await getWishlist();
      if (wishlistResult.isLeft()) {
        return wishlistResult;
      }

      final currentWishlist = wishlistResult.getOrElse(
            () => Wishlist(items: [], lastUpdated: DateTime.now()),
      );

      if (currentWishlist.items.any((item) => item.product.id == productId)) {
        return Right(currentWishlist);
      }

      // Fetch product from remote data source
      final productModel = await remoteDataSource.getProductById(productId);
      final product = productModel.toEntity();

      final newItem = WishlistItem(
        product: product,
        addedAt: DateTime.now(),
      );

      final updatedItems = [...currentWishlist.items, newItem];

      final updatedWishlist = currentWishlist.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final wishlistModel = WishlistModel.fromEntity(updatedWishlist);
      await localDataSource.cacheWishlist(wishlistModel);

      return Right(updatedWishlist);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to add to wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, Wishlist>> removeFromWishlist(String productId) async {
    try {
      final wishlistResult = await getWishlist();
      if (wishlistResult.isLeft()) {
        return wishlistResult;
      }

      final currentWishlist = wishlistResult.getOrElse(
            () => Wishlist(items: [], lastUpdated: DateTime.now()),
      );

      final updatedItems = currentWishlist.items.where(
            (item) => item.product.id != productId,
      ).toList();

      final updatedWishlist = currentWishlist.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final wishlistModel = WishlistModel.fromEntity(updatedWishlist);
      await localDataSource.cacheWishlist(wishlistModel);

      return Right(updatedWishlist);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to remove from wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearWishlist() async {
    try {
      await localDataSource.clearWishlist();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to clear wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, int>> getWishlistItemCount() async {
    try {
      final wishlistResult = await getWishlist();
      return wishlistResult.fold(
            (failure) => Left(failure),
            (wishlist) => Right(wishlist.items.length),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get wishlist item count: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> isProductInWishlist(String productId) async {
    try {
      final wishlistResult = await getWishlist();
      return wishlistResult.fold(
            (failure) => Left(failure),
            (wishlist) => Right(wishlist.items.any((item) => item.product.id == productId)),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to check if product is in wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, WishlistItem?>> getWishlistItem(String productId) async {
    try {
      final wishlistResult = await getWishlist();
      return wishlistResult.fold(
            (failure) => Left(failure),
            (wishlist) => Right(wishlist.items.firstWhere(
              (item) => item.product.id == productId,
          orElse: () => null,
        )),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get wishlist item: $e'));
    }
  }
}


