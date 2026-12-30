import 'package:flutter/material.dart';
class PageHeading extends StatelessWidget {
  const PageHeading({super.key, required this.title, required this.subtitle, this.center = true});
  final String title, subtitle;
  final bool center;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
    children: [
      Text(title, textAlign: center ? TextAlign.center : TextAlign.start,
        style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 9),
      Text(subtitle, textAlign: center ? TextAlign.center : TextAlign.start,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]);
}
