import 'package:dartz/dartz.dart';
import '../../../../shared/failure.dart';
import '../entities/auth_result.dart';
import '../params/login_params.dart';
import '../params/register_user_params.dart';
import '../params/verify_otp_params.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AuthResult>> login(LoginParams params);
  Future<Either<Failure, AuthResult>> register(RegisterUserParams params);
  Future<Either<Failure, AuthResult>> google();
  Future<Either<Failure, AuthResult>> verifyOtp(VerifyOtpParams params);
  Future<Either<Failure, Unit>> resendOtp(String email);
  Future<Either<Failure, Unit>> forgotPassword(String email);
  Future<Either<Failure, Unit>> logout(String token);
}
