import 'package:equatable/equatable.dart';

/// Base class for all product events
abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load products
class LoadProductsEvent extends ProductEvent {
  final int skip;
  final int limit;
  final String? category;
  final String? brand;
  final bool isRefresh;

  const LoadProductsEvent({
    this.skip = 0,
    this.limit = 20,
    this.category,
    this.brand,
    this.isRefresh = false,
  });

  @override
  List<Object?> get props => [skip, limit, category, brand, isRefresh];
}

/// Event to load more products (pagination)
class LoadMoreProductsEvent extends ProductEvent {
  final int skip;
  final int limit;
  final String? category;
  final String? brand;

  const LoadMoreProductsEvent({
    required this.skip,
    required this.limit,
    this.category,
    this.brand,
  });

  @override
  List<Object?> get props => [skip, limit, category, brand];
}

/// Event to search products
class SearchProductsEvent extends ProductEvent {
  final String query;
  final int skip;
  final int limit;

  const SearchProductsEvent({
    required this.query,
    this.skip = 0,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [query, skip, limit];
}

/// Event to get product detail
class GetProductDetailEvent extends ProductEvent {
  final int productId;

  const GetProductDetailEvent({required this.productId});

  @override
  List<Object?> get props => [productId];
}

/// Event to filter products by category
class FilterByCategoryEvent extends ProductEvent {
  final String category;

  const FilterByCategoryEvent({required this.category});

  @override
  List<Object?> get props => [category];
}

/// Event to clear search
class ClearSearchEvent extends ProductEvent {
  const ClearSearchEvent();
}

/// Event to clear filters
class ClearFiltersEvent extends ProductEvent {
  const ClearFiltersEvent();
}

/// Event to add a new product
class AddProductEvent extends ProductEvent {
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

  const AddProductEvent({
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
  });

  @override
  List<Object?> get props => [
        title,
        description,
        price,
        discountPercentage,
        rating,
        stock,
        brand,
        category,
        thumbnail,
        images,
      ];
}

/// Event to update an existing product
class UpdateProductEvent extends ProductEvent {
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

  const UpdateProductEvent({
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
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        discountPercentage,
        rating,
        stock,
        brand,
        category,
        thumbnail,
        images,
      ];
}

/// Event to delete a product
class DeleteProductEvent extends ProductEvent {
  final String id;

  const DeleteProductEvent({required this.id});

  @override
  List<Object?> get props => [id];
}







