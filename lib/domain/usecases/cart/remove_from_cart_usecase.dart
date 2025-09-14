import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/cart_repository.dart';

/// Use case for clearing the cart
class ClearCartUseCase {
  final CartRepository repository;

  ClearCartUseCase(this.repository);

  /// Execute clear cart
  Future<Either<Failure, void>> call() async {
    return await repository.clearCart();
  }
}