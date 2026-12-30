import '../../domain/entities/conversation.dart';
class MessagesDummyDataSource {
  List<Conversation> _threads=[
    const Conversation(id:'m1',company:'Alfama Coffee',contact:'Sofia · Hiring manager',colorValue:0xFF16795C,jobId:'j1',unread:2,
      messages:[ChatMessage(text:'Hi! We received your application for our barista shift. We’ll review your profile shortly.',mine:false,time:'10:24'),
        ChatMessage(text:'Please let us know if you have any questions about the shift.',mine:false,time:'10:32')]),
    const Conversation(id:'m2',company:'Swift Lisbon',contact:'Recruitment team',colorValue:0xFF303D55,jobId:'j2',unread:1,
      messages:[ChatMessage(text:'Great news! Your shift is confirmed.',mine:false,time:'Yesterday')]),
    const Conversation(id:'m3',company:'Rose & Bean',contact:'Tomás · Store manager',colorValue:0xFFC43E79,jobId:'j3',unread:0,
      messages:[ChatMessage(text:'Thank you for joining our team.',mine:false,time:'Monday')]),
    const Conversation(id:'m4',company:'Lume Studio',contact:'Ana · Hiring manager',colorValue:0xFF8D6147,jobId:'j4',unread:0,
      messages:[ChatMessage(text:'We’ll update you once a decision has been made.',mine:false,time:'Monday')]),
    for(final entry in ['General support','Account support','Payment support','Shift support','Report a problem'].indexed)
      Conversation(id:'support${entry.$1}',company:entry.$2,contact:'Grab Job Search',colorValue:0xFF075BEA,unread:0,support:true,
        messages:const [ChatMessage(text:'Hello! How can we help you today?',mine:false,time:'Today')]),
  ];
  List<Conversation> load()=>List.unmodifiable(_threads);
  List<Conversation> read(String id){_threads=[for(final t in _threads) t.id==id?t.copyWith(unread:0):t];return load();}
  List<Conversation> send(String id,String text){
    final now=DateTime.now();
    final time='${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}';
    _threads=[for(final t in _threads) t.id==id?t.copyWith(messages:[...t.messages,ChatMessage(text:text,mine:true,time:time)],unread:0):t];
    return load();
  }
  List<Conversation> mute(String id){_threads=[for(final t in _threads)t.id==id?t.copyWith(muted:!t.muted):t];return load();}
  List<Conversation> delete(String id){_threads=_threads.where((t)=>t.id!=id).toList();return load();}
}
