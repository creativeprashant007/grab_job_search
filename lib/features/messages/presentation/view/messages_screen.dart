import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/filter_row.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../domain/entities/conversation.dart';
import '../bloc/messages_cubit.dart';

class MessagesScreen extends StatefulWidget{
  const MessagesScreen({super.key});
  @override State<MessagesScreen> createState()=>_MessagesScreenState();
}
class _MessagesScreenState extends State<MessagesScreen>{
  final query=TextEditingController();String filter='All';
  final recent=<String>['Alfama Coffee','Barista','Swift Lisbon','General support'];
  bool searching=false;
  @override void dispose(){query.dispose();super.dispose();}
  @override Widget build(BuildContext context){
    final threads=context.watch<MessagesCubit>().state;
    final jobs=context.watch<JobsCubit>().state;
    final q=query.text.trim().toLowerCase();
    final list=threads.where((t)=>(filter=='All'||filter=='Unread'&&t.unread>0||filter=='Employers'&&!t.support||filter=='Support'&&t.support)
      &&(q.isEmpty||'${t.company} ${t.contact} ${jobs.find(t.jobId??'')?.title??''} ${t.messages.map((m)=>m.text).join(' ')}'.toLowerCase().contains(q))).toList();
    return WorkspacePage(tab:true,title:'Messages',children:[
      Row(children:[Expanded(child:TextField(controller:query,onTap:()=>setState(()=>searching=true),onChanged:(_)=>setState((){}),
        decoration:InputDecoration(hintText:'Search messages, companies or jobs',prefixIcon:const Icon(Icons.search),suffixIcon:q.isEmpty?null:IconButton(
          onPressed:(){query.clear();setState((){});},icon:const Icon(Icons.close))))),
        if(searching)TextButton(onPressed:(){query.clear();FocusScope.of(context).unfocus();setState(()=>searching=false);},child:const Text('Cancel'))]),
      const SizedBox(height:12),
      if(searching&&q.isEmpty&&recent.isNotEmpty)...[
        Row(children:[Expanded(child:Text('Recent searches',style:Theme.of(context).textTheme.titleMedium)),TextButton(onPressed:()=>setState(recent.clear),child:const Text('Clear all'))]),
        for(final item in recent)ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.history),title:Text(item),trailing:const Icon(Icons.north_west,size:16),onTap:(){query.text=item;setState((){});}),
      ]else...[
        FilterRow(labels:const ['All','Unread','Employers','Support'],selected:filter,onChanged:(v)=>setState(()=>filter=v)),
        const SizedBox(height:15),
        if(list.isEmpty)EmptyState(title:'No messages found',description:q.isEmpty?'Conversations in this category will appear here.':'Try another keyword or company name.',icon:Icons.forum_outlined),
        for(final thread in list)Padding(padding:const EdgeInsets.only(bottom:10),child:SurfaceCard(onTap:() {
          FocusScope.of(context).unfocus();
          if(q.isNotEmpty&&!recent.contains(query.text.trim()))recent.insert(0,query.text.trim());
          context.read<MessagesCubit>().read(thread.id);
          AppNavigation.push<void>(context,AppRoutes.chat,args:thread.id);
        },child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
            AvatarTile(thread.company,color:Color(thread.colorValue),icon:thread.support?Icons.support_agent:null,size:47),const SizedBox(width:12),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(thread.company,style:Theme.of(context).textTheme.titleMedium,maxLines:1,overflow:TextOverflow.ellipsis),
              Text(thread.contact,style:Theme.of(context).textTheme.bodySmall,maxLines:1,overflow:TextOverflow.ellipsis),
              const SizedBox(height:5),Text(thread.messages.isEmpty?'Start a conversation':thread.messages.last.text,maxLines:1,overflow:TextOverflow.ellipsis,
                style:Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight:thread.unread>0?FontWeight.w600:FontWeight.w400)),
            ])),const SizedBox(width:8),
            Column(crossAxisAlignment:CrossAxisAlignment.end,children:[
              Text(thread.messages.isEmpty?'':thread.messages.last.time,style:Theme.of(context).textTheme.bodySmall?.copyWith(fontSize:10)),
              const SizedBox(height:8),if(thread.unread>0)CircleAvatar(radius:11,backgroundColor:Theme.of(context).colorScheme.primary,
                child:Text('${thread.unread}',style:TextStyle(color:Theme.of(context).colorScheme.onPrimary,fontSize:11)))else const Icon(Icons.chevron_right,size:19),
            ]),
          ]),
          if(filter=='Employers'&&jobs.find(thread.jobId??'')!=null)...[const SizedBox(height:10),
            Container(padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:Theme.of(context).colorScheme.primaryContainer,borderRadius:BorderRadius.circular(9)),
              child:Row(children:[const Icon(Icons.calendar_today_outlined,size:15),const SizedBox(width:8),Expanded(child:Text('${jobs.find(thread.jobId!)!.title} · ${jobs.find(thread.jobId!)!.dateLabel}',style:Theme.of(context).textTheme.bodySmall))]))]
        ]))),
      ]
    ]);
  }
}
Conversation? findConversation(List<Conversation> threads,String id){for(final t in threads){if(t.id==id)return t;}return null;}
