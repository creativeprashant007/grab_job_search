import 'package:flutter/material.dart';
import '../widgets/step_draft.dart';
import '../widgets/step_layout.dart';
import '../widgets/upload_picker.dart';
class VideoStep extends StatelessWidget {
  const VideoStep({super.key, required this.draft});
  final StepDraft draft;
  @override
  Widget build(BuildContext context) => StepLayout(index: 3, section: 'Work profile',
    title: 'Video introduction', subtitle: 'Introduce yourself and tell employers what makes you a good fit.', children: [
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.video_camera_front_outlined, color: Theme.of(context).colorScheme.primary), SizedBox(height: 10),
          Text('What to include', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 8), Text('• Your name and experience\n• Your communication skills\n• Why you are interested in this work\n• Keep it to 1–2 minutes'),
        ])),
      const SizedBox(height: 18),
      UploadPicker(title: 'Introduction video', description: 'MP4, MOV or AVI · up to 100 MB',
        field: 'video', extensions: const ['mp4','mov','avi'], maxMb: 100, onBusy: draft.uploadBusy, onChanged: (files) => draft.files['video'] = files),
    ]);
}
