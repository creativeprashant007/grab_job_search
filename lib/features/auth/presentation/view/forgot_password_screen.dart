import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/validation/validators.dart';
import '../../../../shared/widgets/atoms/app_button.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../../../../shared/widgets/atoms/inline_error.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
import '../../../../shared/widgets/organisms/app_page_scaffold.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key, required this.onBack});
  final VoidCallback onBack;
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}
class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  @override
  void dispose() { email.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => BlocBuilder<AuthBloc, AuthState>(builder: (context,state) =>
    AppPageScaffold(title: 'Reset password', onBack: state is AuthLoading ? null : widget.onBack,
      body: Column(children: [
        const PageHeading(title: 'Forgot your password?', subtitle: 'Enter your email to request a secure password reset link.'),
        const SizedBox(height: 24),
        Form(key: form, child: AppTextField(controller: email, label: 'Email address', keyboardType: TextInputType.emailAddress, validator: Validators.email)),
        if (state is AuthFailed) InlineError(state.message),
        if (state is AuthNotice) Padding(padding: const EdgeInsets.all(12), child: Text(state.message)),
      ]),
      footer: AppButton(label: 'Send reset link', loading: state is AuthLoading, onPressed: () {
        if (form.currentState!.validate()) context.read<AuthBloc>().add(ResetSubmitted(email.text.trim()));
      })));
}
