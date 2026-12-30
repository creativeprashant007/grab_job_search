import '../entities/conversation.dart';
abstract interface class MessagesRepository {
  Future<List<Conversation>> load();Future<List<Conversation>> read(String id);
  Future<List<Conversation>> send(String id,String text);Future<List<Conversation>> mute(String id);Future<List<Conversation>> delete(String id);
}
