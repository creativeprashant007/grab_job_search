import '../../domain/entities/onboarding_step.dart';
sealed class OnboardingState { const OnboardingState(); }
class OnboardingIdle extends OnboardingState { const OnboardingIdle(); }
class OnboardingSaving extends OnboardingState { const OnboardingSaving(); }
class OnboardingFailed extends OnboardingState { const OnboardingFailed(this.message); final String message; }
class OnboardingSaved extends OnboardingState {
  const OnboardingSaved(this.next, {this.name}); final OnboardingStep next; final String? name;
}
