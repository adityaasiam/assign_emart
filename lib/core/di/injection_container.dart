// lib/core/di/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Data sources
import '../../data/datasources/local_datasource.dart';
import '../../data/datasources/remote_datasource.dart';

// Repositories (impls)
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/wishlist_repository_impl.dart';

// Domain repositories (interfaces)
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/repositories/wishlist_repository.dart';

// Usecases (domain)
import '../../domain/usecases/auth/login_usecase.dart';
import '../../domain/usecases/auth/logout_usecase.dart';
import '../../domain/usecases/auth/register_usecase.dart';

// Cart usecases
import '../../domain/usecases/cart/add_to_cart_usecase.dart';
import '../../domain/usecases/cart/remove_from_cart_usecase.dart';
import '../../domain/usecases/cart/get_cart_usecase.dart';
import '../../domain/usecases/cart/update_cart_item_usecase.dart';
import '../../domain/usecases/cart/clear_cart_usecase.dart';

// Product usecases
import '../../domain/usecases/product/get_products_usecase.dart';
import '../../domain/usecases/product/get_product_detail_usecase.dart';
import '../../domain/usecases/product/search_products_usecase.dart';
import '../../domain/usecases/product/add_product_usecase.dart';
import '../../domain/usecases/product/update_product_usecase.dart';
import '../../domain/usecases/product/delete_product_usecase.dart';

// Wishlist usecases
import '../../domain/usecases/wishlist/add_to_wishlist_usecase.dart';
import '../../domain/usecases/wishlist/remove_from_wishlist_usecase.dart';
import '../../domain/usecases/wishlist/get_wishlist_usecase.dart';
import '../../domain/usecases/wishlist/clear_wishlist_usecase.dart';

// Presentation / BLoC
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/product/product_bloc.dart';
import '../../presentation/bloc/cart/cart_bloc.dart';
import '../../presentation/bloc/wishlist/wishlist_bloc.dart';

final sl = GetIt.instance;

/// Initialize dependency injection
Future<void> init() async {
  // External dependencies
  await _initExternal();

  // Data sources
  _initDataSources();

  // Repositories
  _initRepositories();

  // Use cases
  _initUseCases();

  // BLoC
  _initBloc();
}

/// Initialize external dependencies
Future<void> _initExternal() async {
  // Initialize Firebase (callers must ensure firebase options are configured)
  await Firebase.initializeApp();

  // Initialize Hive
  await Hive.initFlutter();

  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => http.Client());

  // SharedPreferences is async to initialize, register it as an async singleton
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPrefs);
}

/// Initialize data sources
void _initDataSources() {
  sl.registerLazySingleton<LocalDataSource>(
        () => LocalDataSourceImpl(sharedPreferences: sl()),
  );

  sl.registerLazySingleton<RemoteDataSource>(
        () => RemoteDataSourceImpl(firestore: sl(), httpClient: sl()),
  );
}

/// Initialize repositories
void _initRepositories() {
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<ProductRepository>(
        () => ProductRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<CartRepository>(
        () => CartRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<WishlistRepository>(
        () => WishlistRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
    ),
  );
}

/// Initialize use cases
void _initUseCases() {
  // Auth use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));

  // Product use cases
  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetProductDetailUseCase(sl()));
  sl.registerLazySingleton(() => SearchProductsUseCase(sl()));
  sl.registerLazySingleton(() => AddProductUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl()));

  // Cart use cases
  sl.registerLazySingleton(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromCartUseCase(sl()));
  sl.registerLazySingleton(() => GetCartUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCartItemUseCase(sl()));
  sl.registerLazySingleton(() => ClearCartUseCase(sl()));

  // Wishlist use cases
  sl.registerLazySingleton(() => AddToWishlistUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromWishlistUseCase(sl()));
  sl.registerLazySingleton(() => GetWishlistUseCase(sl()));
  sl.registerLazySingleton(() => ClearWishlistUseCase(sl()));
}

/// Initialize BLoC / Cubits
void _initBloc() {
  sl.registerFactory(
        () => AuthBloc(
      loginUseCase: sl(),
      logoutUseCase: sl(),
      registerUseCase: sl(),
    ),
  );

  sl.registerFactory(
        () => ProductBloc(
      getProductsUseCase: sl(),
      getProductDetailUseCase: sl(),
      searchProductsUseCase: sl(),
      addProductUseCase: sl(),
      updateProductUseCase: sl(),
      deleteProductUseCase: sl(),
    ),
  );

  sl.registerFactory(
        () => CartBloc(
      addToCartUseCase: sl(),
      removeFromCartUseCase: sl(),
      getCartUseCase: sl(),
      updateCartItemUseCase: sl(),
      clearCartUseCase: sl(),
    ),
  );

  sl.registerFactory(
        () => WishlistBloc(
      addToWishlistUseCase: sl(),
      removeFromWishlistUseCase: sl(),
      getWishlistUseCase: sl(),
      clearWishlistUseCase: sl(),
    ),
  );
}
