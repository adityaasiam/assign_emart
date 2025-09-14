import 'package:equatable/equatable.dart';
import 'wishlist_item.dart';

class Wishlist extends Equatable {
  final List<WishlistItem> items;

  const Wishlist({required this.items});

  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;

  Wishlist copyWith({List<WishlistItem>? items}) {
    return Wishlist(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
