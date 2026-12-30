import '../entities/conversation.dart';
import '../repository/messages_repository.dart';
class MessagesUseCases {
  const MessagesUseCases(this.repository);final MessagesRepository repository;
  Future<List<Conversation>> load()=>repository.load();
  Future<List<Conversation>> read(String id)=>repository.read(id);
  Future<List<Conversation>> send(String id,String text)=>repository.send(id,text);
  Future<List<Conversation>> mute(String id)=>repository.mute(id);
  Future<List<Conversation>> delete(String id)=>repository.delete(id);
}
