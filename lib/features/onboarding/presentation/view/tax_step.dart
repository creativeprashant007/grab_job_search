import 'package:flutter/material.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
class TaxStep extends StatefulWidget {
  const TaxStep({super.key, required this.draft});
  final StepDraft draft;
  @override
  State<TaxStep> createState() => _TaxStepState();
}
class _TaxStepState extends State<TaxStep> {
  final nif = TextEditingController(), niss = TextEditingController(), address = TextEditingController(), home = TextEditingController();
  void update() => widget.draft.fields.addAll({'nif': nif.text.trim(), 'niss': niss.text.trim(),
    'residential_address': address.text.trim(), 'home_area': home.text.trim()});
  @override
  void initState() { super.initState(); for (final c in [nif,niss,address,home]) { c.addListener(update); } update(); }
  @override
  void dispose() { for (final c in [nif,niss,address,home]) { c.dispose(); } super.dispose(); }
  String? digits(String? text, int count) {
    final value = text?.trim() ?? '';
    if (value.isEmpty) return null;
    return value.length == count && RegExp(r'^\d+$').hasMatch(value) ? null : 'Enter $count digits.';
  }
  @override
  Widget build(BuildContext context) => StepLayout(index: 1, section: 'Work profile',
    title: 'Tax & employment details', subtitle: 'Add your Portuguese tax, social security and address details. You can skip this for now.', children: [
      Text('Tax information', style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 12),
      AppTextField(controller: nif, label: 'NIF (optional)', keyboardType: TextInputType.number, validator: (v) => digits(v,9)),
      const SizedBox(height: 12),
      AppTextField(controller: niss, label: 'NISS (optional)', keyboardType: TextInputType.number, validator: (v) => digits(v,11)),
      const SizedBox(height: 22),
      Text('Address information', style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 12),
      AppTextField(controller: address, label: 'Residential address', maxLines: 2),
      const SizedBox(height: 12),
      AppTextField(controller: home, label: 'Home area'),
      const SizedBox(height: 12),
      const Text('Use fictional details when testing the demo.', style: TextStyle(fontSize: 12)),
    ]);
}
