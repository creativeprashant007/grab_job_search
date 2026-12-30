import 'package:dartz/dartz.dart';
import '../../../../shared/failure.dart';
import '../entities/onboarding_step.dart';
import '../params/submit_step_params.dart';

abstract interface class OnboardingRepository {
  Future<Either<Failure, OnboardingStep>> status(String token);
  Future<Either<Failure, OnboardingStep>> submit(SubmitStepParams params);
}
