import 'package:flutter/material.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
class AvailabilityStep extends StatefulWidget {
  const AvailabilityStep({super.key, required this.draft});
  final StepDraft draft;
  @override
  State<AvailabilityStep> createState() => _AvailabilityStepState();
}
class _AvailabilityStepState extends State<AvailabilityStep> {
  final days = <String>{};
  String shift = 'Any time';
  int radius = 10;
  bool available = true;
  void update() => widget.draft.fields.addAll({'days':days.toList(),'preferred_shift':shift,'travel_radius_km':radius,'available_now':available});
  @override
  void initState() { super.initState(); update(); }
  @override
  Widget build(BuildContext context) => StepLayout(index: 4, section: 'Work profile',
    title: 'Availability', subtitle: 'Tell us when you can work and how far you are willing to travel.', children: [
      Text('Available days', style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [for (final day in ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'])
        FilterChip(label: Text(day), selected: days.contains(day), onSelected: (v) => setState(() {
          if (v) { days.add(day); } else { days.remove(day); } update();
        }))]),
      const SizedBox(height: 20),
      DropdownButtonFormField<String>(value: shift, decoration: const InputDecoration(labelText: 'Preferred shift'),
        items: [for (final time in ['Any time','Morning','Afternoon','Evening','Night']) DropdownMenuItem(value: time, child: Text(time))],
        onChanged: (v) => setState(() { shift = v ?? 'Any time'; update(); })),
      const SizedBox(height: 18),
      DropdownButtonFormField<int>(value: radius, decoration: const InputDecoration(labelText: 'Travel radius'),
        items: [for (final km in [5,10,20,30,50,100]) DropdownMenuItem(value: km, child: Text('$km km'))],
        onChanged: (v) => setState(() { radius = v ?? 10; update(); })),
      const SizedBox(height: 18),
      SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Available now'),
        subtitle: const Text('Ready to start work immediately'), value: available,
        onChanged: (v) => setState(() { available = v; update(); })),
    ]);
}
