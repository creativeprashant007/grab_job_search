import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../repository/auth_repository.dart';
import '../entities/auth_result.dart';

class GoogleSignInUseCase implements UseCase<AuthResult, NoParams> {
  const GoogleSignInUseCase(this.repository);
  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthResult>> call(NoParams params) => repository.google();
}
