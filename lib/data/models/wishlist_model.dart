// lib/data/models/wishlist_model.dart
import 'package:json_annotation/json_annotation.dart';
import 'wishlist_item_model.dart';

part 'wishlist_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WishlistModel {
  final List<WishlistItemModel> items;

  WishlistModel({required this.items});

  factory WishlistModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistModelToJson(this);
}
