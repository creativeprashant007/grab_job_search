import 'package:flutter/material.dart';
class InlineError extends StatelessWidget {
  const InlineError(this.message, {super.key});
  final String message;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity, padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Theme.of(context).colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(10)),
    child: Text(message, style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer)));
}
