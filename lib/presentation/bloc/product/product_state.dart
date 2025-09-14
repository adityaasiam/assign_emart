import 'package:equatable/equatable.dart';
import '../../../domain/entities/product.dart';

/// Base class for all product states
abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ProductInitial extends ProductState {
  const ProductInitial();
}

/// Loading state
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Loading more products state
class ProductLoadingMore extends ProductState {
  final List<Product> products;
  final int total;
  final int skip;
  final int limit;
  final String? currentCategory;
  final String? currentBrand;
  final String? currentSearchQuery;

  const ProductLoadingMore({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
    this.currentCategory,
    this.currentBrand,
    this.currentSearchQuery,
  });

  @override
  List<Object?> get props => [
        products,
        total,
        skip,
        limit,
        currentCategory,
        currentBrand,
        currentSearchQuery,
      ];
}

/// Products loaded state
class ProductLoaded extends ProductState {
  final List<Product> products;
  final bool hasMore;
  final int currentSkip;
  final bool isLoadingMore;

  const ProductLoaded({
    required this.products,
    required this.hasMore,
    required this.currentSkip,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [
        products,
        hasMore,
        currentSkip,
        isLoadingMore,
      ];

  ProductLoaded copyWith({
    List<Product>? products,
    bool? hasMore,
    int? currentSkip,
    bool? isLoadingMore,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      currentSkip: currentSkip ?? this.currentSkip,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

/// Product detail loaded state
class ProductDetailLoaded extends ProductState {
  final Product product;

  const ProductDetailLoaded({required this.product});

  @override
  List<Object?> get props => [product];
}

/// Error state
class ProductError extends ProductState {
  final String message;

  const ProductError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Empty state
class ProductEmpty extends ProductState {
  final String message;

  const ProductEmpty({required this.message});

  @override
  List<Object?> get props => [message];
}





