import 'package:flutter/material.dart';
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.index, required this.total, required this.section});
  final int index, total;
  final String section;
  @override
  Widget build(BuildContext context) => Column(children: [
    Row(children: List.generate(total, (i) => Expanded(child: Container(
      height: 5, margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(color: i < index ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outlineVariant,
        borderRadius: BorderRadius.circular(5)))))),
    const SizedBox(height: 10),
    Text('$section · Step $index of $total', style: TextStyle(
      color: Theme.of(context).colorScheme.primary, fontSize: 12, fontWeight: FontWeight.w600)),
  ]);
}
