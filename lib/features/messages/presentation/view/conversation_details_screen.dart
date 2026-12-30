import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_header.dart';
import '../bloc/messages_cubit.dart';
import 'messages_screen.dart';

class ConversationDetailsScreen extends StatelessWidget{
  const ConversationDetailsScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final thread=findConversation(context.watch<MessagesCubit>().state,id);
    final job=context.watch<JobsCubit>().state.find(thread?.jobId??'');
    if(thread==null)return const WorkspacePage(title:'Conversation details',children:[EmptyState(title:'Conversation deleted',description:'Return to your inbox.')]);
    return WorkspacePage(title:'Conversation details',children:[
      if(job!=null)...[JobHeader(job),const SizedBox(height:14)],
      SurfaceCard(child:Row(children:[AvatarTile(thread.company,color:Color(thread.colorValue)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(thread.company,style:Theme.of(context).textTheme.titleMedium),Text(thread.contact)])),
        if(job!=null)TextButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.company,args:job.id),child:const Text('Company'))])),
      const SizedBox(height:16),
      if(job!=null)SurfaceCard(child:Column(children:[
        ListTile(leading:const Icon(Icons.work_outline),title:const Text('Job details'),trailing:const Icon(Icons.chevron_right),onTap:()=>AppNavigation.push<void>(context,AppRoutes.job,args:job.id)),
        const Divider(height:1),ListTile(leading:const Icon(Icons.assignment_outlined),title:const Text('My applications'),trailing:const Icon(Icons.chevron_right),onTap:()=>AppNavigation.push<void>(context,AppRoutes.applications)),
      ])),const SizedBox(height:18),
      SurfaceCard(child:Column(children:[
        SwitchListTile(secondary:const Icon(Icons.notifications_outlined),title:const Text('Conversation notifications'),value:!thread.muted,onChanged:(_)=>context.read<MessagesCubit>().mute(id)),
        const Divider(height:1),ListTile(leading:Icon(Icons.delete_outline,color:Theme.of(context).colorScheme.error),title:const Text('Delete conversation'),onTap:()async{
          final yes=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Delete conversation?'),content:const Text('This removes the conversation from this demo inbox.'),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Cancel')),TextButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Delete'))]));
          if(yes==true&&context.mounted){await context.read<MessagesCubit>().delete(id);if(context.mounted){Navigator.of(context).popUntil((r)=>r.isFirst);}}
        }),const Divider(height:1),
        ListTile(leading:const Icon(Icons.flag_outlined),title:const Text('Report a problem'),onTap:()=>AppNavigation.push<void>(context,AppRoutes.helpTopic,args:'Report a problem')),
      ])),
    ]);
  }
}
