// lib/data/models/wishlist_item_model.dart
import 'package:json_annotation/json_annotation.dart';

part 'wishlist_item_model.g.dart';

@JsonSerializable()
class WishlistItemModel {
  final int productId;
  final String title;
  final String? note;
  final DateTime createdAt;

  WishlistItemModel({
    required this.productId,
    required this.title,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory WishlistItemModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistItemModelToJson(this);
}


