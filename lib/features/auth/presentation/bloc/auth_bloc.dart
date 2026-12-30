import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/configs/environment.dart';
import '../../domain/params/login_params.dart';
import '../../../../shared/failure.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/google_sign_in_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import '../../domain/usecases/resend_otp_usecase.dart';
import '../../domain/usecases/forgot_password_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this.login, required this.register, required this.google,
    required this.verify, required this.resend, required this.reset, required this.preferences}) : super(const AuthIdle()) {
    on<AuthEvent>(_handle);
  }
  final LoginUseCase login;
  final RegisterUseCase register;
  final GoogleSignInUseCase google;
  final VerifyOtpUseCase verify;
  final ResendOtpUseCase resend;
  final ForgotPasswordUseCase reset;
  final SharedPreferences preferences;
  static const rememberedEmailKey = 'grabjob.remembered_email';

  Future<void> _handle(AuthEvent event, Emitter<AuthState> emit) async {
    if (state is AuthLoading || state is AuthSucceeded) return;
    if(event is DemoPreviewSubmitted && !AppEnvironment.previewEnabled){emit(const AuthFailed('Demo preview is disabled.'));return;}
    emit(const AuthLoading());
    try {
      if (event is ResetSubmitted || event is ResendOtpSubmitted) {
        final result = event is ResetSubmitted ? await reset(event.email) : await resend((event as ResendOtpSubmitted).email);
        result.fold((f) => emit(AuthFailed(f.message)), (_) => emit(AuthNotice(
          event is ResetSubmitted ? 'If the account exists, reset instructions have been requested.' : 'Verification code requested.')));
        return;
      }
      final Either<Failure, AuthResult> result = switch (event) {
        LoginSubmitted e => await login(e.params),
        DemoPreviewSubmitted _ => await login(const LoginParams(email:'preview@grabjob.example',password:'DemoPreview123')),
        RegisterSubmitted e => await register(e.params),
        GoogleSubmitted _ => await google(const NoParams()),
        OtpSubmitted e => await verify(e.params),
        _ => const Left(Failure('Unsupported authentication request.')),
      };
      await result.fold((failure) async => emit(AuthFailed(failure.message)), (data) async {
        if (data.session != null) {
          if (event is LoginSubmitted) {
            if (event.rememberEmail) { await preferences.setString(rememberedEmailKey, event.params.email); }
            else { await preferences.remove(rememberedEmailKey); }
          }
          emit(AuthSucceeded(data.session!));
        } else {
          emit(AuthOtpRequired(data.challengeEmail!));
        }
      });
    } catch (_) { emit(const AuthFailed('Sign-in could not be completed. Please retry.')); }
  }
}
