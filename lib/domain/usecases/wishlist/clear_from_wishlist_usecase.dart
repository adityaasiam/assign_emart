import 'package:dartz/dartz.dart';
import '../../repositories/wishlist_repository.dart';
import '../../../core/errors/failures.dart';

class ClearWishlistUseCase {
  final WishlistRepository repository;

  ClearWishlistUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.clearWishlist();
  }
}
