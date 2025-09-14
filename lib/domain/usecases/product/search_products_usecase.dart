import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../entities/product.dart';
import '../../repositories/product_repository.dart';

class SearchProductsUseCase {
  final ProductRepository repository;

  SearchProductsUseCase(this.repository);

  Future<Either<Failure, ProductListResponse>> call({
    required String query,
    int skip = 0,
    int limit = 20,
  }) async {
    return await repository.searchProducts(
      query: query,
      skip: skip,
      limit: limit,
    );
  }
}