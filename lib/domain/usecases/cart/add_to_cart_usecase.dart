import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

/// Use case for adding product to cart
class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  /// Execute add to cart
  Future<Either<Failure, Cart>> call({
    required String productId,
    int quantity = 1,
  }) async {
    // Validate input
    if (productId.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product ID cannot be empty',
      ));
    }

    if (quantity <= 0) {
      return const Left(ValidationFailure(
        message: 'Quantity must be positive',
      ));
    }

    // Call repository
    return await repository.addToCart(
      productId: productId,
      quantity: quantity,
    );
  }
}