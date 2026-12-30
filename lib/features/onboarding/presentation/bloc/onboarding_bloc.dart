import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/onboarding_step.dart';
import '../../domain/usecases/submit_onboarding_step_usecase.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc(this.submit) : super(const OnboardingIdle()) {
    on<OnboardingSubmitted>((event, emit) async {
      if (state is OnboardingSaving || state is OnboardingSaved) return;
      emit(const OnboardingSaving());
      final result = await submit(event.params);
      result.fold((failure) => emit(OnboardingFailed(failure.message)),
        (next) => emit(OnboardingSaved(next, name: event.params.step == OnboardingStep.profile
          ? event.params.fields['full_name'] as String? : null)));
    });
  }
  final SubmitOnboardingStepUseCase submit;
}
