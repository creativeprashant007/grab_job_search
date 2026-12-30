import 'package:flutter/material.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
import '../widgets/upload_picker.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
class SkillsStep extends StatefulWidget {
  const SkillsStep({super.key, required this.draft});
  final StepDraft draft;
  @override
  State<SkillsStep> createState() => _SkillsStepState();
}
class _SkillsStepState extends State<SkillsStep> {
  final skills = <String>{}, languages = <String>{};
  final coverLetter = TextEditingController();
  int? years;
  void update() => widget.draft.fields.addAll({'years_experience': years, 'skills': skills.toList(),
    'languages': languages.toList(), 'cover_letter': coverLetter.text.trim()});
  @override
  void initState() { super.initState(); coverLetter.addListener(update); update(); }
  @override
  void dispose() { coverLetter.dispose(); super.dispose(); }
  Widget chips(List<String> options, Set<String> selected) => Wrap(spacing: 8, runSpacing: 6, children: [
    for (final item in options) FilterChip(label: Text(item), selected: selected.contains(item),
      onSelected: (value) => setState(() { if (value) { selected.add(item); } else { selected.remove(item); } update(); })),
  ]);
  @override
  Widget build(BuildContext context) => StepLayout(index: 2, section: 'Work profile',
    title: 'Skills & certificates', subtitle: 'Tell us about your experience and add supporting documents.', children: [
      DropdownButtonFormField<int>(decoration: const InputDecoration(labelText: 'Years of experience (optional)'),
        items: [for (final y in [0,1,2,3,4,5,10]) DropdownMenuItem(value: y, child: Text(y == 10 ? '10+ years' : '$y year${y == 1 ? "" : "s"}'))],
        onChanged: (v) => setState(() { years = v; update(); })),
      const SizedBox(height: 18), Text('Skills', style: Theme.of(context).textTheme.titleMedium),
      chips(['Customer service','Hospitality','Food preparation','Sales','Driving','Teamwork','IT','Warehouse'], skills),
      const SizedBox(height: 18), Text('Languages', style: Theme.of(context).textTheme.titleMedium),
      chips(['Portuguese','English','Spanish','French','Nepali','Hindi','Other'], languages),
      const SizedBox(height: 20),
      UploadPicker(title: 'CV / résumé', description: 'PDF or DOCX · up to 10 MB',
        field: 'resume', extensions: const ['pdf','docx'], maxMb: 10, onBusy: widget.draft.uploadBusy, onChanged: (files) => widget.draft.files['resume'] = files),
      const SizedBox(height: 12),
      AppTextField(controller: coverLetter, label: 'Cover letter (optional)', maxLines: 4),
      const SizedBox(height: 12),
      UploadPicker(title: 'Cover letter file', description: 'PDF or DOCX · up to 10 MB',
        field: 'cover_letter_file', extensions: const ['pdf','docx'], maxMb: 10, onBusy: widget.draft.uploadBusy, onChanged: (files) => widget.draft.files['cover_letter_file'] = files),
      const SizedBox(height: 12),
      UploadPicker(title: 'Certificates & supporting documents', description: 'PDF, JPG or PNG · up to 5 files, 10 MB each',
        field: 'documents[]', multiple: true, maxFiles: 5, extensions: const ['pdf','jpg','jpeg','png'], maxMb: 10,
        onBusy: widget.draft.uploadBusy, onChanged: (files) => widget.draft.files['documents'] = files),
    ]);
}
