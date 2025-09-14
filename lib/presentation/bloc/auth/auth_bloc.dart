import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/logout_usecase.dart';
import '../../../domain/usecases/auth/register_usecase.dart';
import '../../../domain/entities/user.dart';
import '../../../core/errors/failures.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// BLoC for handling authentication state
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.registerUseCase,
  }) : super(const AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<LogoutEvent>(_onLogout);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<GetCurrentUserEvent>(_onGetCurrentUser);

    // 🔹 Handle guest login
    on<GuestLoginEvent>(_onGuestLogin);
  }

  /// Handle login event
  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await loginUseCase(
      username: event.username,
      password: event.password,
    );

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  /// Handle register event
  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await registerUseCase(
      username: event.username,
      email: event.email,
      password: event.password,
      firstName: event.firstName,
      lastName: event.lastName,
    );

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  /// Handle logout event
  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await logoutUseCase();

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (_) => emit(const AuthUnauthenticated()),
    );
  }

  /// Handle check auth status event
  Future<void> _onCheckAuthStatus(
      CheckAuthStatusEvent event, Emitter<AuthState> emit) async {
    // For now, always unauthenticated
    emit(const AuthUnauthenticated());
  }

  /// Handle get current user event
  Future<void> _onGetCurrentUser(
      GetCurrentUserEvent event, Emitter<AuthState> emit) async {
    emit(const AuthUnauthenticated());
  }

  /// 🔹 Handle guest login
  Future<void> _onGuestLogin(
      GuestLoginEvent event, Emitter<AuthState> emit) async {
    final guestUser = User(
      id: -1,
      username: 'guest',
      email: 'guest@example.com',
      firstName: 'Guest',
      lastName: 'User',
    );

    emit(AuthAuthenticated(user: guestUser));
  }

  /// Map failure to user-friendly message
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection. Please check your network.';
      case ServerFailure:
        return failure.message;
      case AuthFailure:
        return failure.message;
      case ValidationFailure:
        return failure.message;
      case CacheFailure:
        return 'Failed to save data locally.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}
