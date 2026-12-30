import 'package:flutter/material.dart';
import '../atoms/brand_mark.dart';
class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center, children: [
    const BrandMark(size: 43), const SizedBox(width: 10),
    Text.rich(TextSpan(text: 'Grab Job ', style: TextStyle(
      color: Theme.of(context).colorScheme.onSurface, fontSize: 22, fontWeight: FontWeight.w700),
      children: [TextSpan(text: 'Search', style: TextStyle(color: Theme.of(context).colorScheme.primary))])),
  ]);
}
