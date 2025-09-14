import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/wishlist/add_to_wishlist_usecase.dart';
import '../../../domain/usecases/wishlist/remove_from_wishlist_usecase.dart';
import '../../../domain/usecases/wishlist/get_wishlist_usecase.dart';
import '../../../core/errors/failures.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

/// BLoC for handling wishlist state
class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final AddToWishlistUseCase addToWishlistUseCase;
  final RemoveFromWishlistUseCase removeFromWishlistUseCase;
  final GetWishlistUseCase getWishlistUseCase;

  WishlistBloc({
    required this.addToWishlistUseCase,
    required this.removeFromWishlistUseCase,
    required this.getWishlistUseCase,
  }) : super(const WishlistInitial()) {
    on<LoadWishlistEvent>(_onLoadWishlist);
    on<AddToWishlistEvent>(_onAddToWishlist);
    on<RemoveFromWishlistEvent>(_onRemoveFromWishlist);
    on<ClearWishlistEvent>(_onClearWishlist);
  }

  /// Handle load wishlist event
  Future<void> _onLoadWishlist(LoadWishlistEvent event, Emitter<WishlistState> emit) async {
    emit(const WishlistLoading());

    final result = await getWishlistUseCase();

    result.fold(
          (failure) => emit(WishlistError(message: _mapFailureToMessage(failure))),
          (wishlist) {
        if (wishlist.isEmpty) {
          emit(const WishlistEmpty());
        } else {
          emit(WishlistLoaded(wishlist: wishlist));
        }
      },
    );
  }

  /// Handle add to wishlist event
  Future<void> _onAddToWishlist(AddToWishlistEvent event, Emitter<WishlistState> emit) async {
    final result = await addToWishlistUseCase(event.productId as int);

    result.fold(
          (failure) => emit(WishlistError(message: _mapFailureToMessage(failure))),
          (wishlist) => emit(WishlistSuccess(
        message: 'Product added to wishlist',
        wishlist: wishlist,
      )),
    );
  }

  /// Handle remove from wishlist event
  Future<void> _onRemoveFromWishlist(RemoveFromWishlistEvent event, Emitter<WishlistState> emit) async {
    final result = await removeFromWishlistUseCase(event.productId as int);

    result.fold(
          (failure) => emit(WishlistError(message: _mapFailureToMessage(failure))),
          (wishlist) => emit(WishlistSuccess(
        message: 'Product removed from wishlist',
        wishlist: wishlist,
      )),
    );
  }

  /// Handle clear wishlist event
  Future<void> _onClearWishlist(ClearWishlistEvent event, Emitter<WishlistState> emit) async {
    emit(const WishlistLoading());

    // For now, we'll simulate clearing wishlist by loading empty wishlist
    // In a real implementation, you'd have a clear wishlist use case
    emit(const WishlistEmpty());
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
        return 'Failed to save wishlist data.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}


