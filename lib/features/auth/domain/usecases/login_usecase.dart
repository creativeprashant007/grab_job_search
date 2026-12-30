import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../repository/auth_repository.dart';
import '../entities/auth_result.dart';
import '../params/login_params.dart';
class LoginUseCase implements UseCase<AuthResult, LoginParams> {
  const LoginUseCase(this.repository);
  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthResult>> call(LoginParams params) => repository.login(params);
}
