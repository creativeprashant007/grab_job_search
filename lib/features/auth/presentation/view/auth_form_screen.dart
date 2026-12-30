import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/locator.dart';
import '../../../../core/validation/validators.dart';
import '../../../../shared/widgets/atoms/app_button.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../../../../shared/widgets/atoms/inline_error.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
import '../../../../shared/widgets/organisms/app_page_scaffold.dart';
import '../../domain/params/login_params.dart';
import '../../domain/params/register_user_params.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/password_field.dart';
import '../widgets/terms_notice.dart';

class AuthFormScreen extends StatefulWidget {
  const AuthFormScreen({super.key, required this.register, required this.onBack,
    required this.onSwitch, required this.onForgot});
  final bool register;
  final VoidCallback onBack, onSwitch, onForgot;
  @override
  State<AuthFormScreen> createState() => _AuthFormScreenState();
}
class _AuthFormScreenState extends State<AuthFormScreen> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmation = TextEditingController();
  bool remember = false, accepted = false;
  @override
  void initState() {
    super.initState();
    if (!widget.register) {
      email.text = locator<SharedPreferences>().getString(AuthBloc.rememberedEmailKey) ?? '';
      remember = email.text.isNotEmpty;
    }
  }
  @override
  void dispose() { email.dispose(); password.dispose(); confirmation.dispose(); super.dispose(); }
  void _submit() {
    if (!(form.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final bloc = context.read<AuthBloc>();
    if (widget.register) {
      if (!accepted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please accept the terms to continue.'))); return;
      }
      bloc.add(RegisterSubmitted(RegisterUserParams(email: email.text.trim(), password: password.text,
        passwordConfirmation: confirmation.text, acceptedTerms: accepted)));
    } else {
      bloc.add(LoginSubmitted(LoginParams(email: email.text.trim(), password: password.text), remember));
    }
  }
  @override
  Widget build(BuildContext context) => BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
    final busy = state is AuthLoading || state is AuthSucceeded;
    return AppPageScaffold(title: widget.register ? 'Create account' : 'Sign in',
      onBack: busy ? null : widget.onBack,
      body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        PageHeading(title: widget.register ? 'Find your next opportunity' : 'Welcome back!',
          subtitle: widget.register ? 'Create your account to get started.' : 'Sign in to continue your job search.'),
        const SizedBox(height: 28),
        OutlinedButton.icon(onPressed: busy ? null : () {
          if (widget.register && !accepted) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please accept the terms first.'))); return;
          }
          context.read<AuthBloc>().add(const GoogleSubmitted());
        }, icon: const Text('G', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF4285F4))),
          label: Text(ApiConstants.demo ? 'Continue with Google (demo)' : 'Continue with Google')),
        const SizedBox(height: 20),
        const Row(children: [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('OR')), Expanded(child: Divider())]),
        const SizedBox(height: 20),
        AutofillGroup(child: Form(key: form, child: Column(children: [
          AppTextField(controller: email, label: 'Email address', icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress, validator: Validators.email, autofillHints: const [AutofillHints.email]),
          const SizedBox(height: 14),
          PasswordField(controller: password, label: 'Password', validator: widget.register ? Validators.password : Validators.requiredText,
            hints: [widget.register ? AutofillHints.newPassword : AutofillHints.password]),
          if (widget.register) ...[
            const SizedBox(height: 14),
            PasswordField(controller: confirmation, label: 'Confirm password',
              validator: (value) => value == password.text && (value ?? '').isNotEmpty ? null : 'Passwords must match.'),
          ],
        ]))),
        if (widget.register) CheckboxListTile(value: accepted, contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading, title: const Text('I accept the Terms of Service and Privacy Policy.'),
          onChanged: busy ? null : (v) => setState(() => accepted = v ?? false))
        else ...[
          CheckboxListTile(value: remember, contentPadding: EdgeInsets.zero, controlAffinity: ListTileControlAffinity.leading,
            onChanged: busy ? null : (v) => setState(() => remember = v ?? false), title: const Text('Remember email')),
          Align(alignment: Alignment.centerRight, child: TextButton(onPressed: busy ? null : widget.onForgot, child: const Text('Forgot password?'))),
        ],
        if (state is AuthFailed) ...[const SizedBox(height: 12), InlineError(state.message)],
        if (ApiConstants.demo) const Padding(padding: EdgeInsets.only(top: 12), child: Text(
          'Demo: use any valid email and a password. Sign up to walk through onboarding.', textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12))),
      ]),
      footer: Column(children: [
        AppButton(label: widget.register ? 'Create account' : 'Sign in', loading: busy, onPressed: _submit),
        TextButton(onPressed: busy ? null : widget.onSwitch, child: Text(widget.register ? 'Already have an account? Sign in' : "Don’t have an account? Create account")),
        const TermsNotice(),
      ]));
  });
}
