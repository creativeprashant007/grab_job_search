import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../shared/failure.dart';

abstract interface class GoogleAuthService {
  Future<String> getIdToken();
  Future<void> signOut();
}
class DemoGoogleAuthService implements GoogleAuthService {
  @override
  Future<String> getIdToken() async => 'demo-google-token';
  @override
  Future<void> signOut() async {}
}
class NativeGoogleAuthService implements GoogleAuthService {
  bool _initialized = false;
  @override
  Future<String> getIdToken() async {
    if (kIsWeb) throw const Failure('Google sign-in on web requires a configured web OAuth button. Use email for now.');
    if (ApiConstants.googleServerClientId.isEmpty) {
      throw const Failure('Google OAuth is not configured. Use email for now.');
    }
    if (!_initialized) {
      await GoogleSignIn.instance.initialize(
        serverClientId: ApiConstants.googleServerClientId,
        clientId: ApiConstants.googleIosClientId.isEmpty ? null : ApiConstants.googleIosClientId);
      _initialized = true;
    }
    final account = await GoogleSignIn.instance.authenticate();
    final token = account.authentication.idToken;
    if (token == null) throw const Failure('Google did not provide an ID token.');
    return token;
  }
  @override
  Future<void> signOut() async {
    if (_initialized) await GoogleSignIn.instance.signOut();
  }
}
