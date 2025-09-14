import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';

import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';


/// Use case for user login
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// Execute login with username and password
  Future<Either<Failure, User>> call({
    required String username,
    required String password,
  }) async {
    // Validate input
    if (username.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Username cannot be empty',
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

    // Call repository
    final result = await repository.login(
      username: username,
      password: password,
    );

    // Save user data if login successful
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
}

