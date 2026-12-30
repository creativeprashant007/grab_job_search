import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../repository/auth_repository.dart';
import '../entities/auth_result.dart';
import '../params/verify_otp_params.dart';
class VerifyOtpUseCase implements UseCase<AuthResult, VerifyOtpParams> {
  const VerifyOtpUseCase(this.repository);
  final AuthRepository repository;
  @override
  Future<Either<Failure, AuthResult>> call(VerifyOtpParams params) => repository.verifyOtp(params);
}
