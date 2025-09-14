import 'package:equatable/equatable.dart';
import '../../../domain/entities/wishlist_item.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object?> get props => [];
}

class WishlistInitial extends WishlistState {
  const WishlistInitial();
}

class WishlistLoading extends WishlistState {
  const WishlistLoading();
}

class WishlistLoaded extends WishlistState {
  final Wishlist wishlist;

  const WishlistLoaded({required this.wishlist});

  @override
  List<Object?> get props => [wishlist];
}

class WishlistSuccess extends WishlistState {
  final String message;
  final Wishlist wishlist;

  const WishlistSuccess({required this.message, required this.wishlist});

  @override
  List<Object?> get props => [message, wishlist];
}

class WishlistError extends WishlistState {
  final String message;

  const WishlistError({required this.message});

  @override
  List<Object?> get props => [message];
}

class WishlistEmpty extends WishlistState {
  const WishlistEmpty();
}


