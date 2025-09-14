// lib/domain/repositories/auth_repository.dart
import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, Map<String, dynamic>>> login(String email, String password);
  Future<Either<Failure, Map<String, dynamic>>> register(String email, String password);
  Future<Either<Failure, void>> logout();
}
