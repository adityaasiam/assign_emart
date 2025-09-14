import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String category;
  final String thumbnail;
  final List<String> images;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  Map<String, dynamic> toFirestore() => toJson();

  factory ProductModel.fromFirestore(Map<String, dynamic> data) {
    return ProductModel.fromJson(data);
  }

  Product toEntity() => Product(
    id: id,
    title: title,
    description: description,
    price: price,
    discountPercentage: discountPercentage,
    rating: rating,
    stock: stock,
    brand: brand,
    category: category,
    thumbnail: thumbnail,
    images: images,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  factory ProductModel.fromEntity(Product product) => ProductModel(
    id: product.id,
    title: product.title,
    description: product.description,
    price: product.price,
    discountPercentage: product.discountPercentage,
    rating: product.rating,
    stock: product.stock,
    brand: product.brand,
    category: product.category,
    thumbnail: product.thumbnail,
    images: product.images,
    createdAt: product.createdAt,
    updatedAt: product.updatedAt,
  );
}

@JsonSerializable()
class ProductListResponseModel {
  final List<ProductModel> products;
  final int total;
  final int skip;
  final int limit;

  ProductListResponseModel({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory ProductListResponseModel.fromJson(Map<String, dynamic> json) => _$ProductListResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductListResponseModelToJson(this);

  List<Product> toEntity() => products.map((model) => model.toEntity()).toList();
}