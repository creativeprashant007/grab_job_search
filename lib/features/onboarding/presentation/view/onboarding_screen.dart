import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/locator.dart';
import '../../../../core/services/permission_service.dart';
import '../../../../shared/widgets/atoms/app_button.dart';
import '../../../../shared/widgets/atoms/inline_error.dart';
import '../../../../shared/widgets/organisms/app_page_scaffold.dart';
import '../../../auth/domain/entities/login_response.dart';
import '../../../session/presentation/bloc/session_bloc.dart';
import '../../../session/presentation/bloc/session_event.dart';
import '../../domain/entities/onboarding_step.dart';
import '../../domain/params/submit_step_params.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../widgets/step_draft.dart';
import 'availability_step.dart';
import 'permission_step.dart';
import 'preferences_step.dart';
import 'profile_step.dart';
import 'skills_step.dart';
import 'tax_step.dart';
import 'video_step.dart';
import 'welcome_step.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.session});
  final LoginResponse session;
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  final form = GlobalKey<FormState>();
  final draft = StepDraft();
  String? validationError;
  bool requestingPermission = false;
  OnboardingStep get step => widget.session.nextStep;
  bool get permission => step == OnboardingStep.notifications || step == OnboardingStep.locationPermission;
  Future<void> _submit({bool skip = false}) async {
    final bloc = context.read<OnboardingBloc>();
    if (bloc.state is OnboardingSaving || bloc.state is OnboardingSaved || requestingPermission) return;
    setState(() => validationError = null);
    if (draft.uploadsInProgress > 0) { setState(() => validationError = "Please wait for your files to finish loading."); return; }
    if (!skip && !form.currentState!.validate()) return;
    if (!skip) {
      final invalid = switch (step) {
        OnboardingStep.jobs => (draft.fields['job_categories'] as List?)?.isEmpty ?? true,
        OnboardingStep.location => (draft.fields['location_preference'] ?? '') == '',
        OnboardingStep.experience => (draft.fields['experience_level'] ?? '') == '',
        OnboardingStep.availability => (draft.fields['days'] as List?)?.isEmpty ?? true,
        _ => false,
      };
      if (invalid) { setState(() => validationError = 'Select at least one option to continue, or skip for now.'); return; }
    }
    FocusScope.of(context).unfocus();
    final fields = skip ? <String,dynamic>{} : Map<String,dynamic>.of(draft.fields);
    if (permission) {
      setState(() => requestingPermission = true);
      final service = locator<PermissionService>();
      final result = skip ? 'skipped' : step == OnboardingStep.notifications ?
        await service.notifications() : await service.location();
      if (!mounted) return;
      fields['permission_status'] = result;
      setState(() => requestingPermission = false);
    }
    if (!mounted) return;
    bloc.add(OnboardingSubmitted(SubmitStepParams(token: widget.session.token, step: step,
      fields: fields, attachments: skip ? const [] : draft.attachments, skipped: skip)));
  }
  Widget _stepWidget() => switch (step) {
    OnboardingStep.welcome => WelcomeStep(name: widget.session.user.name),
    OnboardingStep.profile => ProfileStep(draft: draft, user: widget.session.user),
    OnboardingStep.jobs || OnboardingStep.location || OnboardingStep.experience => PreferencesStep(step: step, draft: draft),
    OnboardingStep.tax => TaxStep(draft: draft),
    OnboardingStep.skills => SkillsStep(draft: draft),
    OnboardingStep.video => VideoStep(draft: draft),
    OnboardingStep.availability => AvailabilityStep(draft: draft),
    OnboardingStep.notifications || OnboardingStep.locationPermission => PermissionStep(notifications: step == OnboardingStep.notifications),
    OnboardingStep.complete => const SizedBox.shrink(),
  };
  String get label => switch (step) {
    OnboardingStep.welcome => 'Let’s get started',
    OnboardingStep.availability => 'Complete work profile',
    OnboardingStep.notifications => 'Enable notifications',
    OnboardingStep.locationPermission => 'Allow location access',
    _ => 'Continue',
  };
  Future<void> _logout() async {
    final yes = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Sign out?'), content: const Text('Saved steps can be resumed when you sign in again. Unsaved fields will be discarded.'),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(ctx,true), child: const Text('Sign out'))]));
    if (yes == true && mounted) context.read<SessionBloc>().add(const SessionLoggedOut());
  }
  @override
  Widget build(BuildContext context) => BlocConsumer<OnboardingBloc, OnboardingState>(
    listener: (context,state) {
      if (state is OnboardingSaved) context.read<SessionBloc>().add(SessionProgressed(state.next, name: state.name));
    },
    builder: (context,state) {
      final busy = state is OnboardingSaving || state is OnboardingSaved || requestingPermission;
      return AppPageScaffold(title: 'Set up your profile',
        action: IconButton(onPressed: busy ? null : _logout, icon: const Icon(Icons.logout), tooltip: 'Sign out'),
        body: Column(children: [
          AbsorbPointer(absorbing: busy, child: Form(key: form, child: _stepWidget())),
          if (validationError != null) Padding(padding: const EdgeInsets.only(top: 12), child: InlineError(validationError!)),
          if (state is OnboardingFailed) Padding(padding: const EdgeInsets.only(top: 12), child: InlineError(state.message)),
        ]),
        footer: Column(children: [
          AppButton(label: label, loading: busy, onPressed: () => _submit()),
          if (step != OnboardingStep.welcome) TextButton(onPressed: busy ? null : () => _submit(skip: true),
            child: Text(permission ? 'Not now' : 'Skip for now')),
        ]));
    });
}
