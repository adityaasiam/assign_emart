import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/wishlist.dart';
import '../../repositories/wishlist_repository.dart';

/// Use case for adding product to wishlist
class AddToWishlistUseCase {
  final WishlistRepository repository;

  AddToWishlistUseCase(this.repository);

  /// Execute add to wishlist
  Future<Either<Failure, Wishlist>> call({required String productId}) async {
    // Validate input
    if (productId.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product ID cannot be empty',
      ));
    }

    // Call repository
    return await repository.addToWishlist(productId);
  }
}