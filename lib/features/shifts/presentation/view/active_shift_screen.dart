import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_header.dart';
import '../../domain/entities/shift.dart';
import '../bloc/shifts_cubit.dart';
import 'shift_detail_screen.dart';

String durationText(Duration d)=>'${d.inHours.toString().padLeft(2,'0')}:${(d.inMinutes%60).toString().padLeft(2,'0')}:${(d.inSeconds%60).toString().padLeft(2,'0')}';

class ActiveShiftScreen extends StatefulWidget{
  const ActiveShiftScreen({super.key,required this.id});final String id;
  @override State<ActiveShiftScreen> createState()=>_ActiveShiftScreenState();
}
class _ActiveShiftScreenState extends State<ActiveShiftScreen>{
  late final Timer ticker;bool busy=false;
  @override void initState(){super.initState();ticker=Timer.periodic(const Duration(seconds:1),(_){if(mounted)setState((){});});}
  @override void dispose(){ticker.cancel();super.dispose();}
  Future<void> action(ShiftStatus status)async{
    if(busy)return;setState(()=>busy=true);
    final error=await context.read<ShiftsCubit>().action(widget.id,status);
    if(!mounted)return;setState(()=>busy=false);
    if(error!=null)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(error)));
  }
  @override Widget build(BuildContext context){
    final shift=findShift(context.watch<ShiftsCubit>().state,widget.id);
    final job=context.watch<JobsCubit>().state.find(shift?.jobId??'');
    if(shift==null||job==null)return const WorkspacePage(title:'Active shift',children:[EmptyState(title:'Shift unavailable',description:'Return to your shifts.')]);
    final c=Theme.of(context).colorScheme;final started=shift.status==ShiftStatus.working||shift.status==ShiftStatus.onBreak;
    final onBreak=shift.status==ShiftStatus.onBreak;final now=DateTime.now();
    return WorkspacePage(title:onBreak?'Break':started?'Active shift':'Check in',children:[
      JobHeader(job,status:shift.status.label),const SizedBox(height:16),
      if(shift.status==ShiftStatus.upcoming)...[
        SurfaceCard(color:c.primaryContainer,child:Row(children:[Icon(Icons.info_outline,color:c.primary),const SizedBox(width:12),const Expanded(child:Text('Demo location mode. No GPS or geofence verification is performed.'))])),
        const SizedBox(height:20),for(final item in ['Arrive at your work location','Check your shift details','Tap Check in to simulate attendance'])ListTile(leading:Icon(Icons.check_circle_outline,color:c.primary),title:Text(item)),
      ]else if(started)...[
        if(onBreak)...[Center(child:CircleAvatar(radius:42,backgroundColor:c.primaryContainer,child:Icon(Icons.coffee_outlined,size:40,color:c.primary))),
          const SizedBox(height:16),Text('You are on break',style:Theme.of(context).textTheme.titleLarge,textAlign:TextAlign.center),
          const SizedBox(height:8),const Text('Your working time is paused.',textAlign:TextAlign.center),const SizedBox(height:16)],
        SurfaceCard(color:c.primaryContainer,child:Column(children:[Text(onBreak?'Break time':'Total working time',style:Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height:8),Text(durationText(onBreak?shift.breakAt(now):shift.workedAt(now)),style:Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize:36,fontFeatures:const [])),
          Text(onBreak?'Live break timer':'Live demo timer',style:Theme.of(context).textTheme.bodySmall)])),
        const SizedBox(height:14),SurfaceCard(child:Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Scheduled shift'),Text('${job.hours}h',style:Theme.of(context).textTheme.titleLarge)])),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Break time'),Text(durationText(shift.breakAt(now)),style:Theme.of(context).textTheme.titleLarge)]))])),
        const SizedBox(height:14),SurfaceCard(child:ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.account_balance_wallet_outlined),title:const Text('Estimated earnings'),
          subtitle:Text('€${(shift.workedAt(now).inSeconds/3600*((job.minRate+job.maxRate)/2)).toStringAsFixed(2)} · demo only'))),
        if(onBreak)...[const SizedBox(height:16),const Text('Return on time and follow your workplace break guidance.')],
      ]else const EmptyState(title:'Shift not active',description:'This shift is not available for check-in.',icon:Icons.schedule),
    ],footer:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      if(shift.status==ShiftStatus.upcoming)FilledButton(onPressed:busy?null:()=>action(ShiftStatus.working),child:const Text('Check in (demo)')),
      if(onBreak)FilledButton(onPressed:busy?null:()=>action(ShiftStatus.working),child:const Text('End break')),
      if(shift.status==ShiftStatus.working)...[
        OutlinedButton.icon(onPressed:busy?null:()=>action(ShiftStatus.onBreak),icon:const Icon(Icons.coffee_outlined),label:const Text('Start break')),
        const SizedBox(height:9),FilledButton(style:FilledButton.styleFrom(backgroundColor:c.error,foregroundColor:c.onError),onPressed:busy?null:()=>AppNavigation.push<void>(context,AppRoutes.clockOut,args:widget.id),child:const Text('Clock out')),
      ],
    ]));
  }
}
