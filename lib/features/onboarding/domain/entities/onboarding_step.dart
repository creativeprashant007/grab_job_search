enum OnboardingStep {
  welcome, profile, jobs, location, experience, tax, skills, video, availability,
  notifications, locationPermission, complete;

  static OnboardingStep parse(Object? value) {
    return OnboardingStep.values.firstWhere((step) => step.name == value,
      orElse: () => throw FormatException('Unknown onboarding step: $value'));
  }
  OnboardingStep get next => this == complete ? complete : values[index + 1];
}
