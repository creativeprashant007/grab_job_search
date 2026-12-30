import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../shared/failure.dart';
import '../entities/onboarding_step.dart';
import '../repository/onboarding_repository.dart';
class GetOnboardingStatusUseCase implements UseCase<OnboardingStep, String> {
  const GetOnboardingStatusUseCase(this.repository);
  final OnboardingRepository repository;
  @override
  Future<Either<Failure, OnboardingStep>> call(String token) => repository.status(token);
}
