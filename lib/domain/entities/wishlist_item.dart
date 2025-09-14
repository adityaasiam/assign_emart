import 'package:equatable/equatable.dart';
import 'product.dart';

class WishlistItem extends Equatable {
  final Product product;
  final DateTime addedAt;

  const WishlistItem({
    required this.product,
    required this.addedAt,
  });

  @override
  List<Object?> get props => [product, addedAt];
}
