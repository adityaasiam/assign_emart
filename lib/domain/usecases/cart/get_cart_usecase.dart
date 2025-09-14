import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../entities/cart_item.dart';
import '../../repositories/cart_repository.dart';



/// Use case for getting cart
class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase(this.repository);

  /// Execute get cart
  Future<Either<Failure, Cart>> call() async {
    return await repository.getCart();
  }
}

