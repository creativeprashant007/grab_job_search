import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../entities/onboarding_step.dart';
import '../params/submit_step_params.dart';
import '../repository/onboarding_repository.dart';

class SubmitOnboardingStepUseCase implements UseCase<OnboardingStep, SubmitStepParams> {
  const SubmitOnboardingStepUseCase(this.repository);
  final OnboardingRepository repository;
  @override
  Future<Either<Failure, OnboardingStep>> call(SubmitStepParams params) => repository.submit(params);
}
