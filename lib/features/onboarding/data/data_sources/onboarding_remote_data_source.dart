import '../../domain/entities/onboarding_step.dart';
import '../../domain/params/submit_step_params.dart';
abstract interface class OnboardingRemoteDataSource {
  Future<OnboardingStep> status(String token);
  Future<OnboardingStep> submit(SubmitStepParams params);
}
