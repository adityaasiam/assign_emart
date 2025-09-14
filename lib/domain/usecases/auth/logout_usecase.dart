import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../repositories/auth_repository.dart';

/// Use case for user logout
class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  /// Execute logout
  Future<Either<Failure, void>> call() async {
    // Clear user data from local storage
    final clearResult = await repository.clearUser();
    
    if (clearResult.isLeft()) {
      return clearResult;
    }

    // Call repository logout
    return await repository.logout();
  }
}

