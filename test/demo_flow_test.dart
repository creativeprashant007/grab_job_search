import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab_job_search/core/constants/api_constants.dart';
import 'package:grab_job_search/core/services/network_service/demo_api_interceptor.dart';
import 'package:grab_job_search/core/services/network_service/network_service.dart';
import 'package:grab_job_search/features/auth/data/data_sources/remote_data_source/auth_remote_data_source_impl.dart';
import 'package:grab_job_search/features/auth/data/services/google_auth_service.dart';
import 'package:grab_job_search/features/auth/domain/params/login_params.dart';
import 'package:grab_job_search/features/auth/domain/params/register_user_params.dart';
import 'package:grab_job_search/features/auth/domain/params/verify_otp_params.dart';
import 'package:grab_job_search/features/auth/data/repository/auth_repository_impl.dart';
import 'package:grab_job_search/features/onboarding/data/data_sources/onboarding_remote_data_source_impl.dart';
import 'package:grab_job_search/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:grab_job_search/features/onboarding/domain/params/submit_step_params.dart';

void main() {
  late Dio dio;
  late AuthRemoteDataSourceImpl auth;
  late OnboardingRemoteDataSourceImpl onboarding;
  final paths = <String>[];

  setUp(() {
    paths.clear();
    dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      paths.add(options.path); handler.next(options);
    }));
    dio.interceptors.add(DemoApiInterceptor());
    final network = NetworkService(dio);
    auth = AuthRemoteDataSourceImpl(network, DemoGoogleAuthService());
    onboarding = OnboardingRemoteDataSourceImpl(network);
  });
  tearDown(() => dio.close(force: true));

  test('signup calls all step endpoints and completion, then returns complete', () async {
    final result = await auth.register(const RegisterUserParams(
      email: 'new@example.test', password: 'test1234', passwordConfirmation: 'test1234', acceptedTerms: true));
    final session = result.session!;
    expect(session.nextStep, OnboardingStep.welcome);
    var step = session.nextStep;
    for (var i = 0; i < OnboardingStep.complete.index; i++) {
      expect(step, OnboardingStep.values[i]);
      step = await onboarding.submit(SubmitStepParams(token: session.token, step: step, skipped: true));
    }
    expect(step, OnboardingStep.complete);
    expect(await onboarding.status(session.token), OnboardingStep.complete);
    expect(paths, containsAllInOrder([ApiConstants.register, ...OnboardingRemoteDataSourceImpl.paths.values, ApiConstants.complete, ApiConstants.status]));
  });
  test('existing demo email login goes directly to index', () async {
    final result = await auth.login(const LoginParams(email: 'existing@example.test',password: 'test1234'));
    expect(result.session!.nextStep, OnboardingStep.complete);
  });
  test('optional OTP challenge and rejected code', () async {
    final result = await auth.register(const RegisterUserParams(email: 'otp+worker@example.test',
      password: 'test1234', passwordConfirmation: 'test1234', acceptedTerms: true));
    expect(result.challengeEmail, 'otp+worker@example.test');
    final repo = AuthRepositoryImpl(auth);
    final bad = await repo.verifyOtp(const VerifyOtpParams(email: 'otp+worker@example.test',otp: '000000'));
    expect(bad.isLeft(), true);
    final good = await auth.verifyOtp(const VerifyOtpParams(email: 'otp+worker@example.test',otp: '123456'));
    expect(good.session!.nextStep, OnboardingStep.welcome);
  });
  test('save one step then query current server progress', () async {
    final result = await auth.google();
    final token = result.session!.token;
    expect(await onboarding.submit(SubmitStepParams(token: token, step: OnboardingStep.welcome)), OnboardingStep.profile);
    expect(await onboarding.status(token), OnboardingStep.profile);
  });
}
