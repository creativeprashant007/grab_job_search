import '../../domain/entities/attachment.dart';
/// In-memory, per-page draft. Sensitive fields and documents are never
/// written to local preferences or logs. The server owns saved progress.
class StepDraft {
  final fields = <String, dynamic>{};
  int uploadsInProgress = 0;
  void uploadBusy(bool busy) { uploadsInProgress += busy ? 1 : -1; }
  final files = <String, List<Attachment>>{};
  List<Attachment> get attachments => files.values.expand((f) => f).toList();
}
