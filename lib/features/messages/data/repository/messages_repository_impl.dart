import '../../domain/entities/conversation.dart';
import '../../domain/repository/messages_repository.dart';
import '../data_sources/messages_dummy_data_source.dart';
class MessagesRepositoryImpl implements MessagesRepository {
  MessagesRepositoryImpl(this.source);final MessagesDummyDataSource source;
  @override Future<List<Conversation>> load()async=>source.load();
  @override Future<List<Conversation>> read(String id)async=>source.read(id);
  @override Future<List<Conversation>> send(String id,String text)async=>source.send(id,text);
  @override Future<List<Conversation>> mute(String id)async=>source.mute(id);
  @override Future<List<Conversation>> delete(String id)async=>source.delete(id);
}
