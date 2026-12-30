import 'login_response.dart';
class AuthResult {
  const AuthResult.session(LoginResponse value) : session = value, challengeEmail = null;
  const AuthResult.challenge(String email) : session = null, challengeEmail = email;
  final LoginResponse? session;
  final String? challengeEmail;
}
