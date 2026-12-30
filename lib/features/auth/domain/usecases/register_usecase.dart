import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../repository/auth_repository.dart';
import '../entities/auth_result.dart';
import '../params/register_user_params.dart';
class RegisterUseCase implements UseCase<AuthResult, RegisterUserParams> {
  const RegisterUseCase(this.repository);
  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthResult>> call(RegisterUserParams params) => repository.register(params);
}
