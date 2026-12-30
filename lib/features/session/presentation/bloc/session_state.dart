import '../../../auth/domain/entities/login_response.dart';
sealed class SessionState { const SessionState(); }
class SessionLoading extends SessionState { const SessionLoading(); }
class SessionGuest extends SessionState { const SessionGuest(); }
class SessionActive extends SessionState {
  const SessionActive(this.session); final LoginResponse session;
}
class SessionError extends SessionState {
  const SessionError(this.message); final String message;
}
