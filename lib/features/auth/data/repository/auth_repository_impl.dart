import 'package:dartz/dartz.dart';
import '../../../../shared/failure.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/params/login_params.dart';
import '../../domain/params/register_user_params.dart';
import '../../domain/params/verify_otp_params.dart';
import '../../domain/repository/auth_repository.dart';
import '../data_sources/remote_data_source/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.remote);
  final AuthRemoteDataSource remote;
  Future<Either<Failure, T>> _guard<T>(Future<T> Function() call) async {
    try { return Right(await call()); }
    on Failure catch (failure) { return Left(failure); }
    catch (_) { return Left(const Failure('Unable to complete authentication. Please try again.')); }
  }
  @override
  Future<Either<Failure, AuthResult>> login(LoginParams params) => _guard(() => remote.login(params));
  @override
  Future<Either<Failure, AuthResult>> register(RegisterUserParams params) => _guard(() => remote.register(params));
  @override
  Future<Either<Failure, AuthResult>> google() => _guard(remote.google);
  @override
  Future<Either<Failure, AuthResult>> verifyOtp(VerifyOtpParams params) => _guard(() => remote.verifyOtp(params));
  @override
  Future<Either<Failure, Unit>> resendOtp(String email) => _guard(() => remote.resendOtp(email));
  @override
  Future<Either<Failure, Unit>> forgotPassword(String email) => _guard(() => remote.forgotPassword(email));
  @override
  Future<Either<Failure, Unit>> logout(String token) => _guard(() => remote.logout(token));
}
