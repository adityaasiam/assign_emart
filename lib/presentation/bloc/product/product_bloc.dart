import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/product/get_products_usecase.dart';
import '../../../domain/usecases/product/get_product_detail_usecase.dart';
import '../../../domain/usecases/product/search_products_usecase.dart';
import '../../../domain/usecases/product/add_product_usecase.dart';
import '../../../domain/usecases/product/update_product_usecase.dart';
import '../../../domain/usecases/product/delete_product_usecase.dart';
import '../../../core/errors/failures.dart';
import '../../../domain/entities/product.dart';
import 'product_event.dart';
import 'product_state.dart';

/// BLoC for handling product state
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProductsUseCase;
  final GetProductDetailUseCase getProductDetailUseCase;
  final SearchProductsUseCase searchProductsUseCase;
  final AddProductUseCase addProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  ProductBloc({
    required this.getProductsUseCase,
    required this.getProductDetailUseCase,
    required this.searchProductsUseCase,
    required this.addProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  }) : super(const ProductInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<LoadMoreProductsEvent>(_onLoadMoreProducts);
    on<SearchProductsEvent>(_onSearchProducts);
    on<GetProductDetailEvent>(_onGetProductDetail);
    on<FilterByCategoryEvent>(_onFilterByCategory);
    on<ClearSearchEvent>(_onClearSearch);
    on<ClearFiltersEvent>(_onClearFilters);
    on<AddProductEvent>(_onAddProduct);
    on<UpdateProductEvent>(_onUpdateProduct);
    on<DeleteProductEvent>(_onDeleteProduct);
  }

  /// Handle load products event
  Future<void> _onLoadProducts(LoadProductsEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final result = await getProductsUseCase(
      skip: event.skip,
      limit: event.limit,
      category: event.category,
      brand: event.brand,
    );

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (productListResponse) {
        if (productListResponse.products.isEmpty) {
          emit(const ProductEmpty(message: 'No products found'));
        } else {
          emit(ProductLoaded(
            products: productListResponse.products,
            hasMore: productListResponse.hasMore,
            currentSkip: productListResponse.skip,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  /// Handle load more products event
  Future<void> _onLoadMoreProducts(LoadMoreProductsEvent event, Emitter<ProductState> emit) async {
    final currentState = state;
    if (currentState is! ProductLoaded || !currentState.hasMore) {
      return;
    }

    emit(ProductLoadingMore(
      products: currentState.products,
      total: currentState.products.length,
      skip: currentState.currentSkip,
      limit: event.limit,
      currentCategory: event.category,
      currentBrand: event.brand,
      currentSearchQuery: null,
    ));

    final result = await getProductsUseCase(
      skip: event.skip,
      limit: event.limit,
      category: event.category,
      brand: event.brand,
    );

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (productListResponse) {
        final updatedProducts = [...currentState.products, ...productListResponse.products];
        emit(ProductLoaded(
          products: updatedProducts,
          hasMore: productListResponse.hasMore,
          currentSkip: productListResponse.skip,
          isLoadingMore: false,
        ));
      },
    );
  }

  /// Handle search products event
  Future<void> _onSearchProducts(SearchProductsEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final result = await searchProductsUseCase(
      query: event.query,
      skip: event.skip,
      limit: event.limit,
    );

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (productListResponse) {
        if (productListResponse.products.isEmpty) {
          emit(ProductEmpty(message: 'No products found for "${event.query}"'));
        } else {
          emit(ProductLoaded(
            products: productListResponse.products,
            hasMore: productListResponse.hasMore,
            currentSkip: productListResponse.skip,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  /// Handle get product detail event
  Future<void> _onGetProductDetail(GetProductDetailEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final result = await getProductDetailUseCase(event.productId as String);

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (product) => emit(ProductDetailLoaded(product: product)),
    );
  }

  /// Handle filter by category event
  Future<void> _onFilterByCategory(FilterByCategoryEvent event, Emitter<ProductState> emit) async {
    add(LoadProductsEvent(
      category: event.category,
      isRefresh: true,
    ));
  }

  /// Handle clear search event
  Future<void> _onClearSearch(ClearSearchEvent event, Emitter<ProductState> emit) async {
    add(const LoadProductsEvent(isRefresh: true));
  }

  /// Handle clear filters event
  Future<void> _onClearFilters(ClearFiltersEvent event, Emitter<ProductState> emit) async {
    add(const LoadProductsEvent(isRefresh: true));
  }

  /// Handle add product event
  Future<void> _onAddProduct(AddProductEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final now = DateTime.now();
    final product = Product(
      id: '',
      title: event.title,
      description: event.description,
      price: event.price,
      discountPercentage: event.discountPercentage,
      rating: event.rating,
      stock: event.stock,
      brand: event.brand,
      category: event.category,
      thumbnail: event.thumbnail,
      images: event.images,
      createdAt: now,
      updatedAt: now,
    );

    final result = await addProductUseCase(product);

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (addedProduct) {
        add(const LoadProductsEvent(isRefresh: true));
        emit(ProductDetailLoaded(product: addedProduct));
      },
    );
  }

  /// Handle update product event
  Future<void> _onUpdateProduct(UpdateProductEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final product = Product(
      id: event.id,
      title: event.title,
      description: event.description,
      price: event.price,
      discountPercentage: event.discountPercentage,
      rating: event.rating,
      stock: event.stock,
      brand: event.brand,
      category: event.category,
      thumbnail: event.thumbnail,
      images: event.images,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await updateProductUseCase(product);

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (updatedProduct) {
        add(const LoadProductsEvent(isRefresh: true));
        emit(ProductDetailLoaded(product: updatedProduct));
      },
    );
  }

  /// Handle delete product event
  Future<void> _onDeleteProduct(DeleteProductEvent event, Emitter<ProductState> emit) async {
    emit(const ProductLoading());
    final result = await deleteProductUseCase(event.id);

    result.fold(
          (failure) => emit(ProductError(message: _mapFailureToMessage(failure))),
          (_) {
        add(const LoadProductsEvent(isRefresh: true));
        emit(const ProductEmpty(message: 'Product deleted successfully'));
      },
    );
  }

  /// Map failure to user-friendly message
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection. Please check your network.';
      case ServerFailure:
        return (failure as ServerFailure).message;
      case ValidationFailure:
        return (failure as ValidationFailure).message;
      case CacheFailure:
        return 'Failed to load cached data.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}