import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/network_service/network_service.dart';
import '../../../../shared/failure.dart';
import '../../domain/entities/onboarding_step.dart';
import '../../domain/params/submit_step_params.dart';
import '../models/onboarding_response_model.dart';
import 'onboarding_remote_data_source.dart';

class OnboardingRemoteDataSourceImpl implements OnboardingRemoteDataSource {
  OnboardingRemoteDataSourceImpl(this.network);
  final NetworkService network;
  static const paths = {
    OnboardingStep.welcome: ApiConstants.welcome,
    OnboardingStep.profile: ApiConstants.profile,
    OnboardingStep.jobs: ApiConstants.jobs,
    OnboardingStep.location: ApiConstants.location,
    OnboardingStep.experience: ApiConstants.experience,
    OnboardingStep.tax: ApiConstants.tax,
    OnboardingStep.skills: ApiConstants.skills,
    OnboardingStep.video: ApiConstants.video,
    OnboardingStep.availability: ApiConstants.availability,
    OnboardingStep.notifications: ApiConstants.notifications,
    OnboardingStep.locationPermission: ApiConstants.locationPermission,
  };

  @override
  Future<OnboardingStep> status(String token) async =>
      OnboardingResponseModel.nextStep(await network.get(ApiConstants.status, token: token));

  @override
  Future<OnboardingStep> submit(SubmitStepParams params) async {
    final path = paths[params.step];
    if (path == null) throw const Failure('Onboarding is already complete.');
    final fields = <String, dynamic>{...params.fields, 'skipped': params.skipped};
    Object body = fields;
    if (params.attachments.isNotEmpty) {
      final form = FormData();
      for (final item in fields.entries) {
        if (item.value != null) {
          form.fields.add(MapEntry(item.key, item.value is String ? item.value as String : jsonEncode(item.value)));
        }
      }
      for (final file in params.attachments) {
        form.files.add(MapEntry(file.field, MultipartFile.fromBytes(file.bytes, filename: file.name)));
      }
      body = form;
    }
    final response = await network.post(path, body: body, token: params.token);
    final next = OnboardingResponseModel.nextStep(response);
    if (next != params.step.next) {
      throw const Failure('The server returned an unexpected onboarding step. Please sign in again.');
    }
    if (params.step == OnboardingStep.locationPermission) {
      final completion = await network.post(ApiConstants.complete, body: {}, token: params.token);
      if (OnboardingResponseModel.nextStep(completion) != OnboardingStep.complete) {
        throw const Failure('The profile could not be completed. Please retry.');
      }
    }
    return next;
  }
}
