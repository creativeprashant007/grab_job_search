import 'package:flutter/material.dart';
class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.label, required this.onPressed, this.loading = false});
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  @override
  Widget build(BuildContext context) => SizedBox(width:double.infinity,child:FilledButton(
    onPressed: loading ? null : onPressed,
    child: loading ? const SizedBox(width: 21, height: 21,
        child: CircularProgressIndicator(strokeWidth: 2)) : Text(label)));
}
