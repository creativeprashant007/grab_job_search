import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../domain/entities/conversation.dart';
import '../bloc/messages_cubit.dart';
import 'messages_screen.dart';

class ChatScreen extends StatefulWidget{
  const ChatScreen({super.key,required this.id});final String id;
  @override State<ChatScreen> createState()=>_ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen>{
  final input=TextEditingController(),scroll=ScrollController();
  @override void dispose(){input.dispose();scroll.dispose();super.dispose();}
  void send(){final text=input.text.trim();if(text.isEmpty)return;input.clear();context.read<MessagesCubit>().send(widget.id,text);}
  @override Widget build(BuildContext context)=>BlocConsumer<MessagesCubit,List<Conversation>>(
    listener:(context,state)=>WidgetsBinding.instance.addPostFrameCallback((_){if(scroll.hasClients)scroll.animateTo(scroll.position.maxScrollExtent,duration:const Duration(milliseconds:250),curve:Curves.easeOut);}),
    builder:(context,state){
      final thread=findConversation(state,widget.id);final job=context.watch<JobsCubit>().state.find(thread?.jobId??'');
      if(thread==null)return Scaffold(appBar:AppBar(title:const Text('Conversation')),body:const EmptyState(title:'Conversation unavailable',description:'This conversation may have been deleted.'));
      final c=Theme.of(context).colorScheme;
      return Scaffold(appBar:AppBar(title:Row(children:[AvatarTile(thread.company,color:Color(thread.colorValue),size:34),const SizedBox(width:9),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(thread.company,maxLines:1,overflow:TextOverflow.ellipsis),Text(thread.contact,style:Theme.of(context).textTheme.bodySmall,maxLines:1)]))]),
        actions:[IconButton(icon:const Icon(Icons.more_horiz),tooltip:'Conversation details',onPressed:()=>AppNavigation.push<void>(context,AppRoutes.conversation,args:thread.id))]),
        body:SafeArea(child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:680),child:Column(children:[
          if(job!=null)Padding(padding:const EdgeInsets.fromLTRB(16,8,16,8),child:SurfaceCard(onTap:()=>AppNavigation.push<void>(context,AppRoutes.job,args:job.id),
            child:Row(children:[AvatarTile(job.company,color:Color(job.colorValue),size:38),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(job.title,style:Theme.of(context).textTheme.titleMedium),Text('${job.dateLabel} · ${job.time}',style:Theme.of(context).textTheme.bodySmall)])),const Icon(Icons.chevron_right)]))),
          Expanded(child:ListView(controller:scroll,padding:const EdgeInsets.fromLTRB(18,10,18,20),children:[
            Center(child:Text('Conversation preview',style:Theme.of(context).textTheme.bodySmall)),
            const SizedBox(height:18),for(final message in thread.messages)Align(alignment:message.mine?Alignment.centerRight:Alignment.centerLeft,
              child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:290),child:Padding(padding:const EdgeInsets.only(bottom:15),child:Column(
                crossAxisAlignment:message.mine?CrossAxisAlignment.end:CrossAxisAlignment.start,children:[
                  Container(padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:message.mine?c.primary:c.surfaceContainerHighest,borderRadius:BorderRadius.circular(16)),
                    child:Text(message.text,style:TextStyle(color:message.mine?c.onPrimary:c.onSurface,height:1.45))),
                  const SizedBox(height:4),Text(message.time,style:Theme.of(context).textTheme.bodySmall?.copyWith(fontSize:10)),
                ])))),
          ])),
          Container(decoration:BoxDecoration(color:c.surface,border:Border(top:BorderSide(color:c.outlineVariant))),padding:const EdgeInsets.all(12),child:Row(children:[
            Expanded(child:TextField(controller:input,maxLines:4,minLines:1,textInputAction:TextInputAction.send,onSubmitted:(_)=>send(),decoration:const InputDecoration(hintText:'Type a message…'))),
            const SizedBox(width:8),IconButton.filled(onPressed:send,tooltip:'Send demo message',icon:const Icon(Icons.send_rounded)),
          ])),
        ])))));
    });
}
