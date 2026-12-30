import '../../../auth/domain/entities/login_response.dart';
import '../../../onboarding/domain/entities/onboarding_step.dart';
sealed class SessionEvent { const SessionEvent(); }
class SessionStarted extends SessionEvent { const SessionStarted(); }
class SessionAuthenticated extends SessionEvent {
  const SessionAuthenticated(this.session); final LoginResponse session;
}
class SessionProgressed extends SessionEvent {
  const SessionProgressed(this.nextStep, {this.name});
  final OnboardingStep nextStep; final String? name;
}
class SessionLoggedOut extends SessionEvent { const SessionLoggedOut(); }
