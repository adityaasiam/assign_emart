import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/product.dart';
import '../../repositories/product_repository.dart';

/// Use case for adding a new product
class AddProductUseCase {
  final ProductRepository repository;

  AddProductUseCase(this.repository);

  /// Execute add product
  Future<Either<Failure, Product>> call(Product product) async {
    // Validate input
    if (product.title.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product title cannot be empty',
      ));
    }

    if (product.price <= 0) {
      return const Left(ValidationFailure(
        message: 'Product price must be positive',
      ));
    }

    if (product.stock < 0) {
      return const Left(ValidationFailure(
        message: 'Product stock cannot be negative',
      ));
    }

    // Call repository
    return await repository.addProduct(product);
  }
}






