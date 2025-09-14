import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/product.dart';
import '../../repositories/product_repository.dart';



/// Use case for getting product details
class GetProductDetailUseCase {
  final ProductRepository repository;

  GetProductDetailUseCase(this.repository);

  /// Execute get product by id
  Future<Either<Failure, Product>> call(String id) async {
    // Validate input
    if (id.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product ID cannot be empty',
      ));
    }

    // Call repository
    return await repository.getProductById(id);
  }
}

