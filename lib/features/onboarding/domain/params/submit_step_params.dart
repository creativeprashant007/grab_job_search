import '../entities/attachment.dart';
import '../entities/onboarding_step.dart';

class SubmitStepParams {
  const SubmitStepParams({required this.token, required this.step,
    this.fields = const {}, this.attachments = const [], this.skipped = false});
  final String token;
  final OnboardingStep step;
  final Map<String, dynamic> fields;
  final List<Attachment> attachments;
  final bool skipped;
}
