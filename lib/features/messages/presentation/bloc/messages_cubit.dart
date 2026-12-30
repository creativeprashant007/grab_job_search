import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/usecases/messages_usecases.dart';
class MessagesCubit extends Cubit<List<Conversation>> {
  MessagesCubit(this.useCases):super(const []);final MessagesUseCases useCases;
  Future<void> _set(Future<List<Conversation>> result)async{final items=await result;if(!isClosed)emit(items);}
  Future<void> load()=>_set(useCases.load());
  Future<void> read(String id)=>_set(useCases.read(id));
  Future<void> send(String id,String text)=>_set(useCases.send(id,text));
  Future<void> mute(String id)=>_set(useCases.mute(id));
  Future<void> delete(String id)=>_set(useCases.delete(id));
}
