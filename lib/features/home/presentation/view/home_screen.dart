import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_card.dart';
import '../../../profile/presentation/bloc/profile_cubit.dart';
import '../bloc/home_cubit.dart';
import '../../domain/entities/home_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context){
    final c=Theme.of(context).colorScheme;
    final profile=context.watch<ProfileCubit>().state;
    final data=context.watch<HomeCubit>().state;
    final catalog=context.watch<JobsCubit>().state;
    final name=profile?.name??'Alex Johnson';final city=profile?.city??'Lisbon, Portugal';
    final unread=data.notices.where((n)=>!n.read).length;
    final greeting=DateTime.now().hour<12?'Good morning':DateTime.now().hour<18?'Good afternoon':'Good evening';
    final icons=[Icons.restaurant_rounded,Icons.shopping_bag_outlined,Icons.local_shipping_outlined,Icons.event_outlined,Icons.grid_view_rounded];
    return WorkspacePage(tab:true,children:[
      Row(children:[AvatarTile(name,size:50),const SizedBox(width:12),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(greeting,style:Theme.of(context).textTheme.bodySmall),
          Text(name,style:Theme.of(context).textTheme.titleLarge,maxLines:1,overflow:TextOverflow.ellipsis)])),
        IconButton(tooltip:'Notifications',onPressed:()=>AppNavigation.push<void>(context,AppRoutes.notifications),
          icon:Badge(isLabelVisible:unread>0,label:Text('$unread'),child:const Icon(Icons.notifications_none,size:27)))]),
      const SizedBox(height:14),
      InkWell(borderRadius:BorderRadius.circular(8),onTap:()=>AppNavigation.push<void>(context,AppRoutes.search,args:SearchArgs(city:city)),
        child:Row(children:[Icon(Icons.location_on_outlined,color:c.primary,size:20),const SizedBox(width:5),
          Flexible(child:Text(city,style:Theme.of(context).textTheme.titleMedium)),const Icon(Icons.expand_more,size:20)])),
      const SizedBox(height:16),
      Container(padding:const EdgeInsets.all(20),
        decoration:BoxDecoration(color:c.primaryContainer,borderRadius:BorderRadius.circular(24)),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text.rich(TextSpan(style:Theme.of(context).textTheme.headlineMedium?.copyWith(color:c.onPrimaryContainer),children:[
            const TextSpan(text:'Find single-day jobs in '),TextSpan(text:'Portugal',style:TextStyle(color:c.primary))])),
          const SizedBox(height:10),Text('Pick a day, work nearby and get paid.',style:TextStyle(color:c.onPrimaryContainer,fontSize:13)),
          const SizedBox(height:20),
          SurfaceCard(onTap:()=>AppNavigation.push<void>(context,AppRoutes.search,args:SearchArgs(city:city)),padding:const EdgeInsets.symmetric(horizontal:13,vertical:14),
            child:Row(children:[Icon(Icons.search,color:c.primary),const SizedBox(width:10),
              Expanded(child:Text('Search jobs, companies or skills',style:Theme.of(context).textTheme.bodySmall)),
              const Icon(Icons.tune,size:19)]))
        ])),
      const SizedBox(height:20),
      Row(crossAxisAlignment:CrossAxisAlignment.start,children:[for(final entry in data.categories.indexed)
        Expanded(child:InkWell(onTap:()=>AppNavigation.push<void>(context,AppRoutes.results,args:SearchArgs(city:city,category:entry.$2=='More'?'':entry.$2)),borderRadius:BorderRadius.circular(13),
          child:Column(children:[Container(width:54,height:52,decoration:BoxDecoration(color:c.primaryContainer,borderRadius:BorderRadius.circular(14)),
            child:Icon(icons[entry.$1],color:c.primary,size:25)),const SizedBox(height:7),
            Text(entry.$2,textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight:FontWeight.w600),maxLines:2)])))]),
      const SizedBox(height:23),
      SectionHeader('Jobs for you',subtitle:'Matched to your experience and skills',actionLabel:'See all',onAction:()=>AppNavigation.push<void>(context,AppRoutes.results,args:SearchArgs(city:city))),
      const SizedBox(height:12),
      for(final id in data.featuredIds) if(catalog.find(id)!=null) Padding(padding:const EdgeInsets.only(bottom:12),child:JobCard(job:catalog.find(id)!,match:true)),
      const SizedBox(height:5),
      OutlinedButton.icon(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.applications),icon:const Icon(Icons.assignment_outlined),label:const Text('My applications')),
      const SizedBox(height:12),Text('Preview listings · fictional employers',textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall),
    ]);
  }
}
class NotificationsScreen extends StatelessWidget{
  const NotificationsScreen({super.key});
  @override Widget build(BuildContext context)=>BlocBuilder<HomeCubit,HomeData>(builder:(context,state)=>WorkspacePage(title:'Notifications',
    action:TextButton(onPressed:()=>context.read<HomeCubit>().markRead('all'),child:const Text('Read all')),
    children:[for(final n in state.notices) Padding(padding:const EdgeInsets.only(bottom:12),child:SurfaceCard(
      onTap:()=>context.read<HomeCubit>().markRead(n.id),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
        AvatarTile(n.title,icon:Icons.notifications_outlined,size:40),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text(n.title,style:Theme.of(context).textTheme.titleMedium),Text(n.message),Text(n.time,style:Theme.of(context).textTheme.bodySmall)])),
        if(!n.read) CircleAvatar(radius:4,backgroundColor:Theme.of(context).colorScheme.primary)])))]));
}
