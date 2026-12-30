class ChatMessage {
  const ChatMessage({required this.text,required this.mine,required this.time});
  final String text,time;final bool mine;
}
class Conversation {
  const Conversation({required this.id,required this.company,required this.contact,required this.colorValue,
    required this.messages,required this.unread,this.jobId,this.support=false,this.muted=false});
  final String id,company,contact;final int colorValue,unread;
  final List<ChatMessage> messages;final String? jobId;final bool support,muted;
  Conversation copyWith({int? unread,List<ChatMessage>? messages,bool? muted})=>Conversation(
    id:id,company:company,contact:contact,colorValue:colorValue,messages:messages??this.messages,
    unread:unread??this.unread,jobId:jobId,support:support,muted:muted??this.muted);
}
