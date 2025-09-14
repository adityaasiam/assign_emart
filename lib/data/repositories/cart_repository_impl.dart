import 'package:dartz/dartz.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/cart_model.dart';

/// Cart repository implementation
class CartRepositoryImpl implements CartRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;

  CartRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Cart>> getCart() async {
    try {
      final cartModel = await localDataSource.getCachedCart();
      if (cartModel != null) {
        return Right(cartModel.toEntity());
      } else {
        final emptyCart = Cart(
          items: [],
          lastUpdated: DateTime.now(),
        );
        return Right(emptyCart);
      }
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> addToCart({
    required String productId,
    int quantity = 1,
  }) async {
    try {
      // Get current cart
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      // Fetch product from remote data source
      final productResult = await remoteDataSource.getProductById(productId);
      final product = Product(
        id: productResult.id,
        title: productResult.title,
        description: productResult.description,
        price: productResult.price,
        discountPercentage: productResult.discountPercentage,
        rating: productResult.rating,
        stock: productResult.stock,
        brand: productResult.brand,
        category: productResult.category,
        thumbnail: productResult.thumbnail,
        images: productResult.images,
        createdAt: productResult.createdAt,
        updatedAt: productResult.updatedAt,
      );

      // Check if product already exists in cart
      final existingItemIndex = currentCart.items.indexWhere(
            (item) => item.product.id == productId,
      );

      List<CartItem> updatedItems;
      if (existingItemIndex != -1) {
        // Update existing item quantity
        final existingItem = currentCart.items[existingItemIndex];
        updatedItems = List.from(currentCart.items);
        updatedItems[existingItemIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + quantity,
        );
      } else {
        // Add new item
        final newItem = CartItem(
          product: product,
          quantity: quantity,
        );
        updatedItems = [...currentCart.items, newItem];
      }

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      // Save to local storage
      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to add to cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> removeFromCart(String productId) async {
    try {
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      final updatedItems = currentCart.items.where(
            (item) => item.product.id != productId,
      ).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to remove from cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> updateCartItemQuantity({
    required String productId,
    required int quantity,
  }) async {
    try {
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      final updatedItems = currentCart.items.map((item) {
        if (item.product.id == productId) {
          return item.copyWith(quantity: quantity);
        }
        return item;
      }).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to update cart item: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to clear cart: $e'));
    }
  }

  @override
  Future<Either<Failure, int>> getCartItemCount() async {
    try {
      final cartResult = await getCart();
      return cartResult.fold(
            (failure) => Left(failure),
            (cart) => Right(cart.totalItems),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get cart item count: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> isProductInCart(String productId) async {
    try {
      final cartResult = await getCart();
      return cartResult.fold(
            (failure) => Left(failure),
            (cart) => Right(cart.getCartItem(productId as int) != null),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to check if product is in cart: $e'));
    }
  }

  @override
  Future<Either<Failure, CartItem?>> getCartItem(String productId) async {
    try {
      final cartResult = await getCart();
      return cartResult.fold(
            (failure) => Left(failure),
            (cart) => Right(cart.getCartItem(productId as int)),
      );
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get cart item: $e'));
    }
  }
}