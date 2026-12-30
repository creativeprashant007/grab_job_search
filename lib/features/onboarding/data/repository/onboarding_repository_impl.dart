import 'package:dartz/dartz.dart';
import '../../../../shared/failure.dart';
import '../../domain/entities/onboarding_step.dart';
import '../../domain/params/submit_step_params.dart';
import '../../domain/repository/onboarding_repository.dart';
import '../data_sources/onboarding_remote_data_source.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this.remote);
  final OnboardingRemoteDataSource remote;
  Future<Either<Failure, OnboardingStep>> _guard(Future<OnboardingStep> Function() request) async {
    try { return Right(await request()); }
    on Failure catch (e) { return Left(e); }
    catch (_) { return const Left(Failure('Unable to save your progress. Please retry.')); }
  }
  @override
  Future<Either<Failure, OnboardingStep>> status(String token) => _guard(() => remote.status(token));
  @override
  Future<Either<Failure, OnboardingStep>> submit(SubmitStepParams params) => _guard(() => remote.submit(params));
}
