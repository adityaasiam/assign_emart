abstract class WishlistEvent {
  const WishlistEvent();
}

class LoadWishlistEvent extends WishlistEvent {
  const LoadWishlistEvent();
}

class AddToWishlistEvent extends WishlistEvent {
  final String productId;

  const AddToWishlistEvent({required this.productId});
}

class RemoveFromWishlistEvent extends WishlistEvent {
  final String productId;

  const RemoveFromWishlistEvent({required this.productId});
}

class ClearWishlistEvent extends WishlistEvent {
  const ClearWishlistEvent();
}


