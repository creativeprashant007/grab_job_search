import 'package:flutter/material.dart';
import '../../../../core/validation/validators.dart';
import '../../../../shared/widgets/atoms/app_text_field.dart';
import '../../../auth/domain/entities/current_user.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
import '../widgets/upload_picker.dart';
class ProfileStep extends StatefulWidget {
  const ProfileStep({super.key, required this.draft, required this.user});
  final StepDraft draft;
  final CurrentUser user;
  @override
  State<ProfileStep> createState() => _ProfileStepState();
}
class _ProfileStepState extends State<ProfileStep> {
  late final TextEditingController name, email, phone, city;
  void update() { widget.draft.fields.addAll({'full_name':name.text.trim(), 'email':email.text.trim(),
    'phone_number':phone.text.trim(), 'current_location':city.text.trim()}); }
  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.user.name);
    email = TextEditingController(text: widget.user.email);
    phone = TextEditingController(); city = TextEditingController();
    update();
    for (final c in [name,email,phone,city]) { c.addListener(update); }
  }
  @override
  void dispose() { for (final c in [name,email,phone,city]) { c.dispose(); } super.dispose(); }
  @override
  Widget build(BuildContext context) => StepLayout(index: 1, section: 'About you',
    title: 'Complete your profile', subtitle: 'Help employers get to know you.', children: [
      const Center(child: CircleAvatar(radius: 38, child: Icon(Icons.person_outline, size: 38))),
      const SizedBox(height: 20),
      AppTextField(controller: name, label: 'Full name', validator: Validators.requiredText, icon: Icons.person_outline),
      const SizedBox(height: 12),
      AppTextField(controller: email, label: 'Email', enabled: false, icon: Icons.mail_outline),
      const SizedBox(height: 12),
      AppTextField(controller: phone, label: 'Phone number (+351 …)', validator: Validators.phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined),
      const SizedBox(height: 12),
      AppTextField(controller: city, label: 'Current city', hint: 'Lisbon, Portugal', validator: Validators.requiredText, icon: Icons.location_on_outlined),
      const SizedBox(height: 16),
      UploadPicker(title: 'Profile photo (optional)', description: 'JPG or PNG · up to 5 MB',
        field: 'photo', extensions: const ['jpg','jpeg','png'], maxMb: 5, onBusy: widget.draft.uploadBusy, onChanged: (files) => widget.draft.files['photo'] = files),
    ]);
}
