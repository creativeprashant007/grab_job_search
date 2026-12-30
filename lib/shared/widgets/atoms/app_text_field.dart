import 'package:flutter/material.dart';
class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.controller, required this.label,
    this.hint, this.icon, this.keyboardType, this.validator, this.obscure = false,
    this.suffix, this.autofillHints, this.maxLines = 1, this.enabled = true});
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool obscure;
  final Widget? suffix;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final bool enabled;
  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller, enabled: enabled, keyboardType: keyboardType,
    obscureText: obscure, maxLines: obscure ? 1 : maxLines, validator: validator,
    autofillHints: autofillHints, autocorrect: !obscure,
    decoration: InputDecoration(labelText: label, hintText: hint,
      prefixIcon: icon == null ? null : Icon(icon, size: 20), suffixIcon: suffix));
}
