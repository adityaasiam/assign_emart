import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../entities/wishlist_item.dart';
import '../../repositories/wishlist_repository.dart';


/// Use case for getting wishlist
class GetWishlistUseCase {
  final WishlistRepository repository;

  GetWishlistUseCase(this.repository);

  /// Execute get wishlist
  Future<Either<Failure, Wishlist>> call() async {
    return await repository.getWishlist();
  }
}

















