import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../repository/auth_repository.dart';


class LogoutUseCase implements UseCase<Unit, String> {
  const LogoutUseCase(this.repository);
  final AuthRepository repository;
  @override
  Future<Either<Failure, Unit>> call(String params) => repository.logout(params);
}
