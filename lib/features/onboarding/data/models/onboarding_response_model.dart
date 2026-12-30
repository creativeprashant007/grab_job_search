import '../../domain/entities/onboarding_step.dart';
abstract final class OnboardingResponseModel {
  static OnboardingStep nextStep(Map<String, dynamic> json) {
    final data = json['data'];
    return OnboardingStep.parse(json['next_step'] ?? (data is Map ? data['next_step'] : null));
  }
}
