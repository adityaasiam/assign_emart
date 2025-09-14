import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/product_repository.dart';

/// Use case for deleting a product
class DeleteProductUseCase {
  final ProductRepository repository;

  DeleteProductUseCase(this.repository);

  /// Execute delete product
  Future<Either<Failure, void>> call(String id) async {
    // Validate input
    if (id.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product ID cannot be empty',
      ));
    }

    // Call repository
    return await repository.deleteProduct(id);
  }
}






