import '../../domain/params/submit_step_params.dart';
sealed class OnboardingEvent { const OnboardingEvent(); }
class OnboardingSubmitted extends OnboardingEvent {
  const OnboardingSubmitted(this.params);
  final SubmitStepParams params;
}
