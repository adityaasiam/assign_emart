import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/cart/add_to_cart_usecase.dart';
import '../../../domain/usecases/cart/remove_from_cart_usecase.dart';
import '../../../domain/usecases/cart/get_cart_usecase.dart';
import '../../../domain/usecases/cart/update_cart_item_usecase.dart';
import '../../../domain/usecases/cart/remove_from_cart_usecase.dart';
import '../../../core/errors/failures.dart';
import '../../../domain/usecases/cart/update_cart_item_usecase.dart';
import 'cart_event.dart';
import 'cart_state.dart';

/// BLoC for handling cart state
class CartBloc extends Bloc<CartEvent, CartState> {
  final AddToCartUseCase addToCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final GetCartUseCase getCartUseCase;
  final UpdateCartItemQuantityUseCase updateCartItemQuantityUseCase;
  final ClearCartUseCase clearCartUseCase;

  CartBloc({
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
    required this.getCartUseCase,
    required this.updateCartItemQuantityUseCase,
    required this.clearCartUseCase,
  }) : super(const CartInitial()) {
    on<LoadCartEvent>(_onLoadCart);
    on<AddToCartEvent>(_onAddToCart);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<UpdateCartItemQuantityEvent>(_onUpdateCartItemQuantity);
    on<ClearCartEvent>(_onClearCart);
  }

  /// Handle load cart event
  Future<void> _onLoadCart(LoadCartEvent event, Emitter<CartState> emit) async {
    emit(const CartLoading());

    final result = await getCartUseCase();

    result.fold(
          (failure) => emit(CartError(message: _mapFailureToMessage(failure))),
          (cart) {
        if (cart?.isEmpty) {
          emit(const CartEmpty());
        } else {
          emit(CartLoaded(cart: cart));
        }
      },
    );
  }

  /// Handle add to cart event
  Future<void> _onAddToCart(AddToCartEvent event, Emitter<CartState> emit) async {
    final result = await addToCartUseCase(
      productId: event.productId,
      quantity: event.quantity,
    );

    result.fold(
          (failure) => emit(CartError(message: _mapFailureToMessage(failure))),
          (cart) => emit(CartSuccess(
        message: 'Product added to cart',
        cart: cart,
      )),
    );
  }

  /// Handle remove from cart event
  Future<void> _onRemoveFromCart(RemoveFromCartEvent event, Emitter<CartState> emit) async {
    final result = await removeFromCartUseCase(productId: event.productId);

    result.fold(
          (failure) => emit(CartError(message: _mapFailureToMessage(failure))),
          (cart) => emit(CartSuccess(
        message: 'Product removed from cart',
        cart: cart,
      )),
    );
  }

  /// Handle update cart item quantity event
  Future<void> _onUpdateCartItemQuantity(UpdateCartItemQuantityEvent event, Emitter<CartState> emit) async {
    final result = await updateCartItemQuantityUseCase(
      productId: event.productId,
      quantity: event.quantity,
    );

    result.fold(
          (failure) => emit(CartError(message: _mapFailureToMessage(failure))),
          (cart) => emit(CartSuccess(
        message: 'Cart updated',
        cart: cart,
      )),
    );
  }

  /// Handle clear cart event
  Future<void> _onClearCart(ClearCartEvent event, Emitter<CartState> emit) async {
    emit(const CartLoading());

    final result = await clearCartUseCase();

    result.fold(
          (failure) => emit(CartError(message: _mapFailureToMessage(failure))),
          (_) => emit(const CartEmpty()),
    );
  }

  /// Map failure to user-friendly message
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection. Please check your network.';
      case ServerFailure:
        return failure.message;
      case ValidationFailure:
        return failure.message;
      case CacheFailure:
        return 'Failed to save cart data.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}


