import 'package:dartz/dartz.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/services/network_service/network_service.dart';
import '../../../domain/entities/auth_result.dart';
import '../../../domain/params/login_params.dart';
import '../../../domain/params/register_user_params.dart';
import '../../../domain/params/verify_otp_params.dart';
import '../../models/login_response_model.dart';
import '../../services/google_auth_service.dart';
import 'auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this.network, this.googleService);
  final NetworkService network;
  final GoogleAuthService googleService;

  AuthResult _parse(Map<String, dynamic> json, String email) =>
    json['requires_otp'] == true ? AuthResult.challenge(email) :
      AuthResult.session(LoginResponseModel.fromJson(json));

  @override
  Future<AuthResult> login(LoginParams params) async => _parse(
    await network.post(ApiConstants.login, body: params.toJson(), formEncoded: true), params.email);
  @override
  Future<AuthResult> register(RegisterUserParams params) async => _parse(
    await network.post(ApiConstants.register, body: params.toJson()), params.email);
  @override
  Future<AuthResult> google() async => _parse(await network.post(ApiConstants.google,
    body: {'id_token': await googleService.getIdToken()}), '');
  @override
  Future<AuthResult> verifyOtp(VerifyOtpParams params) async => _parse(
    await network.post(ApiConstants.verifyOtp, body: params.toJson()), params.email);
  @override
  Future<Unit> resendOtp(String email) async {
    await network.post(ApiConstants.resendOtp, body: {'email': email}); return unit;
  }
  @override
  Future<Unit> forgotPassword(String email) async {
    await network.post(ApiConstants.forgotPassword, body: {'email': email}); return unit;
  }
  @override
  Future<Unit> logout(String token) async {
    await network.post(ApiConstants.logout, token: token);
    await googleService.signOut();
    return unit;
  }
}
