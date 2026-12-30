import 'package:flutter/material.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../widgets/onboarding_options.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
import '../../domain/entities/onboarding_step.dart';
class PreferencesStep extends StatefulWidget {
  const PreferencesStep({super.key, required this.step, required this.draft});
  final OnboardingStep step;
  final StepDraft draft;
  @override
  State<PreferencesStep> createState() => _PreferencesStepState();
}
class _PreferencesStepState extends State<PreferencesStep> {
  final selected = <String>{};
  final city = TextEditingController();
  bool get jobs => widget.step == OnboardingStep.jobs;
  bool get location => widget.step == OnboardingStep.location;
  Map<String, IconData> get options => jobs ? const {
    'Fruit picker': Icons.agriculture_outlined, 'Barista': Icons.coffee_outlined,
    'Chef': Icons.restaurant_outlined, 'Waiter / waitress': Icons.room_service_outlined,
    'Delivery driver': Icons.delivery_dining, 'Receptionist': Icons.support_agent,
    'Retail assistant': Icons.storefront_outlined, 'Warehouse operative': Icons.inventory_2_outlined,
  } : location ? const {
    'Use current location': Icons.my_location, 'Lisbon, Portugal': Icons.location_on_outlined,
    'Remote': Icons.laptop_mac, 'Anywhere': Icons.public, 'Search another city': Icons.search,
  } : const {
    'Student / fresher': Icons.school_outlined, 'Entry level': Icons.work_outline,
    'Mid level': Icons.stairs_outlined, 'Senior level': Icons.star_border, 'Manager / director': Icons.business_center_outlined,
  };
  void update() {
    if (jobs) { widget.draft.fields['job_categories'] = selected.toList(); }
    else if (location) {
      widget.draft.fields['location_preference'] = selected.isEmpty ? '' : selected.first;
      widget.draft.fields['city'] = selected.contains('Search another city') ? city.text.trim() : null;
    } else { widget.draft.fields['experience_level'] = selected.isEmpty ? '' : selected.first; }
  }
  @override
  void initState() { super.initState(); city.addListener(update); update(); }
  @override
  void dispose() { city.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => StepLayout(index: jobs ? 2 : location ? 3 : 4, section: 'About you',
    title: jobs ? 'What job are you looking for?' : location ? 'Where would you like to work?' : 'What’s your experience level?',
    subtitle: jobs ? 'Select one or more job categories.' : location ? 'Choose your preferred work location.' : 'We’ll use this to match you with suitable jobs.',
    children: [
      OnboardingOptions(options: options, selected: selected, onSelected: (value) => setState(() {
        if (jobs) { if (!selected.add(value)) selected.remove(value); }
        else { selected..clear()..add(value); } update();
      })),
      if (location && selected.contains('Search another city')) AppTextField(controller: city, label: 'City',
        validator: (v) => (v ?? '').trim().isEmpty ? 'Enter a city.' : null),
      if (location && selected.contains('Use current location')) const Padding(padding: EdgeInsets.all(8),
        child: Text('You can grant location access at the end of onboarding. This starter saves your preference only.')),
    ]);
}
