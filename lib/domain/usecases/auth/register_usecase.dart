import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';


/// Use case for user registration
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  /// Execute user registration
  Future<Either<Failure, User>> call({
    required String username,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    // Validate input
    if (username.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Username cannot be empty',
      ));
    }

    if (email.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Email cannot be empty',
      ));
    }

    if (!_isValidEmail(email)) {
      return const Left(ValidationFailure(
        message: 'Please enter a valid email address',
      ));
    }

    if (password.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Password cannot be empty',
      ));
    }

    if (password.length < 6) {
      return const Left(ValidationFailure(
        message: 'Password must be at least 6 characters',
      ));
    }

    if (firstName.isEmpty) {
      return const Left(ValidationFailure(
        message: 'First name cannot be empty',
      ));
    }

    if (lastName.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Last name cannot be empty',
      ));
    }

    // Call repository
    final result = await repository.register(
      username: username,
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );

    // Save user data if registration successful
    return result.fold(
      (failure) => Left(failure),
      (user) async {
        final saveResult = await repository.saveUser(user);
        return saveResult.fold(
          (failure) => Left(failure),
          (_) => Right(user),
        );
      },
    );
  }

  /// Validate email format
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}

