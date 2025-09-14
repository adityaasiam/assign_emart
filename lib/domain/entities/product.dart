/// Domain entity for a single Product
class Product {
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

  Product({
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

  /// Computed discounted price
  double get discountedPrice {
    return price - (price * discountPercentage / 100);
  }

  /// Helper for product card image
  String get displayImage {
    return images.isNotEmpty ? images.first : thumbnail;
  }

  /// Convert back to entity (useful for models extending this class)
  Product toEntity() => this;
}

/// Domain entity for product list response (pagination, etc.)
class ProductListResponse {
  final List<Product> products;
  final int total;
  final int skip;
  final int limit;

  ProductListResponse({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  /// Check if there are more products to load
  bool get hasMore {
    return skip + limit < total;
  }

  /// Convert back to entity
  ProductListResponse toEntity() => this;
}