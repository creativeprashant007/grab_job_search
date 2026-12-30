import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
import 'step_progress.dart';
class StepLayout extends StatelessWidget {
  const StepLayout({super.key, required this.title, required this.subtitle, required this.index,
    required this.section, required this.children});
  final String title, subtitle, section;
  final int index;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    StepProgress(index: index, total: 4, section: section),
    const SizedBox(height: 24),
    PageHeading(title: title, subtitle: subtitle),
    const SizedBox(height: 25),
    ...children,
  ]);
}
