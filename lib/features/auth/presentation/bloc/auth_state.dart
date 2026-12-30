import '../../domain/entities/login_response.dart';
sealed class AuthState { const AuthState(); }
class AuthIdle extends AuthState { const AuthIdle(); }
class AuthLoading extends AuthState { const AuthLoading(); }
class AuthFailed extends AuthState { const AuthFailed(this.message); final String message; }
class AuthSucceeded extends AuthState { const AuthSucceeded(this.session); final LoginResponse session; }
class AuthOtpRequired extends AuthState { const AuthOtpRequired(this.email); final String email; }
class AuthNotice extends AuthState { const AuthNotice(this.message); final String message; }
