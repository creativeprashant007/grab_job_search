import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/attachment.dart';

class UploadPicker extends StatefulWidget {
  const UploadPicker({super.key, required this.title, required this.description,
    required this.field, required this.extensions, required this.maxMb,
    required this.onChanged, required this.onBusy, this.multiple = false, this.maxFiles = 1});
  final String title, description, field;
  final List<String> extensions;
  final int maxMb, maxFiles;
  final bool multiple;
  final ValueChanged<List<Attachment>> onChanged;
  final ValueChanged<bool> onBusy;
  @override
  State<UploadPicker> createState() => _UploadPickerState();
}
class _UploadPickerState extends State<UploadPicker> {
  List<Attachment> files = [];
  bool picking = false;
  String? error;
  Future<void> pick() async {
    setState(() { picking = true; error = null; });
    final onBusy = widget.onBusy;
    onBusy(true);
    try {
      final mediaTypes = <String, String>{
        'pdf':'application/pdf','doc':'application/msword',
        'docx':'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'jpg':'image/jpeg','jpeg':'image/jpeg','png':'image/png','mp4':'video/mp4',
        'mov':'video/quicktime','avi':'video/x-msvideo'};
      final types = [XTypeGroup(label: widget.title, extensions: widget.extensions,
        mimeTypes: widget.extensions.map((ext) => mediaTypes[ext] ?? 'application/octet-stream').toSet().toList(),
        uniformTypeIdentifiers: widget.extensions.map((ext) => <String,String>{
          'pdf':'com.adobe.pdf','doc':'com.microsoft.word.doc','docx':'org.openxmlformats.wordprocessingml.document',
          'jpg':'public.jpeg','jpeg':'public.jpeg','png':'public.png','mp4':'public.mpeg-4',
          'mov':'com.apple.quicktime-movie','avi':'public.avi'}[ext] ?? 'public.data').toSet().toList())];
      final List<XFile> selected;
      if (widget.multiple) { selected = await openFiles(acceptedTypeGroups: types); }
      else { final file = await openFile(acceptedTypeGroups: types); selected = file == null ? [] : [file]; }
      if (!mounted || selected.isEmpty) return;
      final incoming = <Attachment>[];
      for (final file in selected.take(widget.maxFiles)) {
        final fileExtension = file.name.split('.').last.toLowerCase();
        if (!widget.extensions.contains(fileExtension)) throw const FormatException('Unsupported file type.');
        if (await file.length() > widget.maxMb * 1024 * 1024) throw FormatException('File exceeds ${widget.maxMb} MB.');
        incoming.add(Attachment(field: widget.field, name: file.name, bytes: await file.readAsBytes()));
      }
      if (!mounted) return;
      setState(() { files = incoming; if (selected.length > widget.maxFiles) error = 'Only the first ${widget.maxFiles} files were selected.'; });
      widget.onChanged(List.unmodifiable(files));
    } on FormatException catch (e) { if (mounted) setState(() => error = e.message); }
    catch (_) { if (mounted) setState(() => error = 'Unable to select files. Try again.'); }
    finally { onBusy(false); if (mounted) setState(() => picking = false); }
  }
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12), border: Border.all(color: Theme.of(context).colorScheme.outlineVariant)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(widget.title, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 5), Text(widget.description, style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: picking ? null : pick, icon: Icon(Icons.upload_file),
        label: Text(picking ? 'Reading files…' : 'Choose ${widget.multiple ? "files" : "file"}')),
      for (final file in files) ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.description_outlined),
        title: Text(file.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: IconButton(tooltip: 'Remove file', icon: Icon(Icons.close), onPressed: picking ? null : () {
          setState(() => files = files.where((f) => f != file).toList()); widget.onChanged(List.unmodifiable(files));
        })),
      if (error != null) Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
    ]));
}
