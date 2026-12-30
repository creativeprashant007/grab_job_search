import 'package:flutter/material.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
class PasswordField extends StatefulWidget {
  const PasswordField({super.key, required this.controller, required this.label, required this.validator, this.hints});
  final TextEditingController controller;
  final String label;
  final String? Function(String?) validator;
  final Iterable<String>? hints;
  @override
  State<PasswordField> createState() => _PasswordFieldState();
}
class _PasswordFieldState extends State<PasswordField> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) => AppTextField(controller: widget.controller,
    label: widget.label, validator: widget.validator, icon: Icons.lock_outline,
    obscure: hidden, autofillHints: widget.hints,
    suffix: IconButton(icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
      tooltip: hidden ? 'Show password' : 'Hide password', onPressed: () => setState(() => hidden = !hidden)));
}
