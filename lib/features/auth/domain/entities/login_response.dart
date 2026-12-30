import '../../../onboarding/domain/entities/onboarding_step.dart';
import 'current_user.dart';
class LoginResponse {
  const LoginResponse({required this.token, required this.user, required this.nextStep});
  final String token;
  final CurrentUser user;
  final OnboardingStep nextStep;
  LoginResponse copyWith({OnboardingStep? nextStep, CurrentUser? user}) =>
    LoginResponse(token: token, user: user ?? this.user, nextStep: nextStep ?? this.nextStep);
}
