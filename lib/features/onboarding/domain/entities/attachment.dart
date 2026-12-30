import 'dart:typed_data';
class Attachment {
  const Attachment({required this.field, required this.name, required this.bytes});
  final String field;
  final String name;
  final Uint8List bytes;
}
