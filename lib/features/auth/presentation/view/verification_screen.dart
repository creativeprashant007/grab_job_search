import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../shared/widgets/atoms/app_button.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../../../../shared/widgets/atoms/inline_error.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
import '../../../../shared/widgets/organisms/app_page_scaffold.dart';
import '../../domain/params/verify_otp_params.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key, required this.email, required this.onBack});
  final String email;
  final VoidCallback onBack;
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}
class _VerificationScreenState extends State<VerificationScreen> {
  final form = GlobalKey<FormState>();
  final code = TextEditingController();
  @override
  void dispose() { code.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => BlocBuilder<AuthBloc, AuthState>(builder: (context,state) =>
    AppPageScaffold(title: 'Verify email', onBack: state is AuthLoading ? null : widget.onBack,
      body: Column(children: [
        PageHeading(title: 'Check your email', subtitle: 'Enter the verification code sent to ${widget.email}.'),
        const SizedBox(height: 24),
        Form(key: form, child: AppTextField(controller: code, label: '6-digit code',
          keyboardType: TextInputType.number, validator: (v) => RegExp(r'^\d{6}$').hasMatch(v ?? '') ? null : 'Enter six digits.')),
        if (ApiConstants.demo) const Text('Demo OTP: 123456'),
        if (state is AuthFailed) InlineError(state.message),
        if (state is AuthNotice) Text(state.message),
        TextButton(onPressed: state is AuthLoading ? null : () => context.read<AuthBloc>().add(ResendOtpSubmitted(widget.email)),
          child: const Text('Resend code')),
      ]),
      footer: AppButton(label: 'Verify', loading: state is AuthLoading, onPressed: () {
        if (form.currentState!.validate()) context.read<AuthBloc>().add(OtpSubmitted(VerifyOtpParams(email: widget.email, otp: code.text)));
      })));
}
