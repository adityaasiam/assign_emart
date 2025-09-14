import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/cart_item.dart';
import '../../repositories/cart_repository.dart';

/// Use case for updating cart item quantity
class UpdateCartItemQuantityUseCase {
  final CartRepository repository;

  UpdateCartItemQuantityUseCase(this.repository);

  /// Execute update cart item quantity
  Future<Either<Failure, Cart>> call({
    required String productId,
    required int quantity,
  }) async {
    // Validate input
    if (quantity < 0) {
      return const Left(ValidationFailure(
        message: 'Quantity cannot be negative',
      ));
    }

    if (quantity > 99) {
      return const Left(ValidationFailure(
        message: 'Quantity cannot exceed 99',
      ));
    }

    // If quantity is 0, remove from cart
    if (quantity == 0) {
      return await repository.removeFromCart(productId);
    }

    // Call repository
    return await repository.updateCartItemQuantity(
      productId: productId,
      quantity: quantity,
    );
  }
}