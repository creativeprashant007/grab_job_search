import 'package:dartz/dartz.dart';
import '../../../domain/entities/auth_result.dart';
import '../../../domain/params/login_params.dart';
import '../../../domain/params/register_user_params.dart';
import '../../../domain/params/verify_otp_params.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthResult> login(LoginParams params);
  Future<AuthResult> register(RegisterUserParams params);
  Future<AuthResult> google();
  Future<AuthResult> verifyOtp(VerifyOtpParams params);
  Future<Unit> resendOtp(String email);
  Future<Unit> forgotPassword(String email);
  Future<Unit> logout(String token);
}
