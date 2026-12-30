import '../../domain/params/login_params.dart';
import '../../domain/params/register_user_params.dart';
import '../../domain/params/verify_otp_params.dart';
sealed class AuthEvent { const AuthEvent(); }
class LoginSubmitted extends AuthEvent {
  const LoginSubmitted(this.params, this.rememberEmail);
  final LoginParams params; final bool rememberEmail;
}
class RegisterSubmitted extends AuthEvent { const RegisterSubmitted(this.params); final RegisterUserParams params; }
class GoogleSubmitted extends AuthEvent { const GoogleSubmitted(); }
class OtpSubmitted extends AuthEvent { const OtpSubmitted(this.params); final VerifyOtpParams params; }
class ResendOtpSubmitted extends AuthEvent { const ResendOtpSubmitted(this.email); final String email; }
class ResetSubmitted extends AuthEvent { const ResetSubmitted(this.email); final String email; }

class DemoPreviewSubmitted extends AuthEvent { const DemoPreviewSubmitted(); }
