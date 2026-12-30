import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/selection_tile.dart';
class OnboardingOptions extends StatelessWidget {
  const OnboardingOptions({super.key, required this.options, required this.selected, required this.onSelected});
  final Map<String, IconData> options;
  final Set<String> selected;
  final ValueChanged<String> onSelected;
  @override
  Widget build(BuildContext context) => Column(children: [
    for (final entry in options.entries) Padding(padding: const EdgeInsets.only(bottom: 10),
      child: SelectionTile(label: entry.key, icon: entry.value,
        selected: selected.contains(entry.key), onTap: () => onSelected(entry.key))),
  ]);
}
