import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/product.dart';
import '../../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<Failure, ProductListResponse>> call({
    int skip = 0,
    int limit = 20,
    String? category,
    String? brand,
  }) async {
    return await repository.getProducts(
      skip: skip,
      limit: limit,
      category: category,
      brand: brand,
    );
  }
}