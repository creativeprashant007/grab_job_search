import '../../../onboarding/domain/entities/onboarding_step.dart';
import '../../domain/entities/current_user.dart';
import '../../domain/entities/login_response.dart';

abstract final class LoginResponseModel {
  static LoginResponse fromJson(Map<String, dynamic> json) {
    final raw = json['data'];
    if (raw is! Map) throw const FormatException('Missing user data.');
    final token = json['token'] ?? raw['token'];
    final id = raw['id'] ?? raw['uid'];
    final email = raw['email'];
    if (token is! String || token.isEmpty || id == null || email is! String) {
      throw const FormatException('Invalid session response.');
    }
    return LoginResponse(token: token, user: CurrentUser(
      id: id.toString(), email: email, name: (raw['name'] ?? raw['displayName'] ?? '').toString()),
      nextStep: OnboardingStep.parse(json['next_step'] ?? raw['next_step']));
  }

  static Map<String, dynamic> toJson(LoginResponse session) => {
    'status': true, 'token': session.token, 'next_step': session.nextStep.name,
    'data': {'id': session.user.id, 'email': session.user.email, 'name': session.user.name},
  };
}
