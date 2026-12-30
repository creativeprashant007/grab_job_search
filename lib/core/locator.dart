import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants/api_constants.dart';
import 'services/network_service/network_service.dart';
import 'services/network_service/demo_api_interceptor.dart';
import 'services/session_manager.dart';
import 'services/permission_service.dart';
import '../features/auth/data/data_sources/remote_data_source/auth_remote_data_source.dart';
import '../features/auth/data/data_sources/remote_data_source/auth_remote_data_source_impl.dart';
import '../features/auth/data/repository/auth_repository_impl.dart';
import '../features/auth/data/services/google_auth_service.dart';
import '../features/auth/domain/repository/auth_repository.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/register_usecase.dart';
import '../features/auth/domain/usecases/google_sign_in_usecase.dart';
import '../features/auth/domain/usecases/verify_otp_usecase.dart';
import '../features/auth/domain/usecases/resend_otp_usecase.dart';
import '../features/auth/domain/usecases/forgot_password_usecase.dart';
import '../features/auth/domain/usecases/logout_usecase.dart';
import '../features/onboarding/data/data_sources/onboarding_remote_data_source.dart';
import '../features/onboarding/data/data_sources/onboarding_remote_data_source_impl.dart';
import '../features/onboarding/data/repository/onboarding_repository_impl.dart';
import '../features/onboarding/domain/repository/onboarding_repository.dart';
import '../features/onboarding/domain/usecases/get_onboarding_status_usecase.dart';
import '../features/onboarding/domain/usecases/submit_onboarding_step_usecase.dart';

import '../features/jobs/data/data_sources/jobs_dummy_data_source.dart';
import '../features/jobs/data/repository/jobs_repository_impl.dart';
import '../features/jobs/domain/usecases/jobs_usecases.dart';
import '../features/home/data/data_sources/home_dummy_data_source.dart';
import '../features/home/data/repository/home_repository_impl.dart';
import '../features/home/domain/usecases/home_usecases.dart';
import '../features/shifts/data/data_sources/shifts_dummy_data_source.dart';
import '../features/shifts/data/repository/shifts_repository_impl.dart';
import '../features/shifts/domain/usecases/shifts_usecases.dart';
import '../features/wallet/data/data_sources/wallet_dummy_data_source.dart';
import '../features/wallet/data/repository/wallet_repository_impl.dart';
import '../features/wallet/domain/usecases/wallet_usecases.dart';
import '../features/messages/data/data_sources/messages_dummy_data_source.dart';
import '../features/messages/data/repository/messages_repository_impl.dart';
import '../features/messages/domain/usecases/messages_usecases.dart';
import '../features/profile/data/data_sources/profile_dummy_data_source.dart';
import '../features/profile/data/repository/profile_repository_impl.dart';
import '../features/profile/domain/usecases/profile_usecases.dart';
import '../features/auth/domain/entities/current_user.dart';

final locator = GetIt.instance;
Future<void> setupLocator({bool demo = ApiConstants.demo, SessionStore? sessionStore}) async {
  final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(seconds: 15), receiveTimeout: const Duration(seconds: 40),
    sendTimeout: const Duration(minutes: 3), headers: {'Accept': 'application/json'}));
  final store = sessionStore ?? SecureSessionStore(const FlutterSecureStorage(), demo: demo);
  locator.registerSingleton<SessionStore>(store);
  locator.registerSingleton<SharedPreferences>(await SharedPreferences.getInstance());
  if (demo) {
    final mock = DemoApiInterceptor();
    try {
      final previous = await store.read();
      if (previous != null) mock.restore(previous);
    } catch (_) { /* startup will surface storage failure */ }
    dio.interceptors.add(mock);
  }
  locator.registerSingleton<NetworkService>(NetworkService(dio));
  locator.registerSingleton<PermissionService>(AppPermissionService(demo: demo));
  locator.registerSingleton<GoogleAuthService>(demo ? DemoGoogleAuthService() : NativeGoogleAuthService());
  locator.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(locator(), locator()));
  locator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(locator()));
  locator.registerLazySingleton(() => LoginUseCase(locator()));
  locator.registerLazySingleton(() => RegisterUseCase(locator()));
  locator.registerLazySingleton(() => GoogleSignInUseCase(locator()));
  locator.registerLazySingleton(() => VerifyOtpUseCase(locator()));
  locator.registerLazySingleton(() => ResendOtpUseCase(locator()));
  locator.registerLazySingleton(() => ForgotPasswordUseCase(locator()));
  locator.registerLazySingleton(() => LogoutUseCase(locator()));
  locator.registerLazySingleton<OnboardingRemoteDataSource>(() => OnboardingRemoteDataSourceImpl(locator()));
  locator.registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(locator()));
  locator.registerLazySingleton(() => GetOnboardingStatusUseCase(locator()));
  locator.registerLazySingleton(() => SubmitOnboardingStepUseCase(locator()));
  locator.registerFactory<JobsUseCases>(() => JobsUseCases(JobsRepositoryImpl(JobsDummyDataSource())));
  locator.registerFactory<HomeUseCases>(() => HomeUseCases(HomeRepositoryImpl(HomeDummyDataSource())));
  locator.registerFactory<ShiftsUseCases>(() => ShiftsUseCases(ShiftsRepositoryImpl(ShiftsDummyDataSource())));
  locator.registerFactory<WalletUseCases>(() => WalletUseCases(WalletRepositoryImpl(WalletDummyDataSource())));
  locator.registerFactory<MessagesUseCases>(() => MessagesUseCases(MessagesRepositoryImpl(MessagesDummyDataSource())));
  locator.registerFactoryParam<ProfileUseCases, CurrentUser, void>((user, _) =>
    ProfileUseCases(ProfileRepositoryImpl(ProfileDummyDataSource(name:user.name,email:user.email))));
}
