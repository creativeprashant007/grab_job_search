import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../index/presentation/bloc/index_bloc.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_header.dart';
import '../../domain/entities/shift.dart';
import '../bloc/shifts_cubit.dart';
import 'active_shift_screen.dart';
import 'shift_detail_screen.dart';

class ClockOutScreen extends StatefulWidget{
  const ClockOutScreen({super.key,required this.id});final String id;
  @override State<ClockOutScreen> createState()=>_ClockOutScreenState();
}
class _ClockOutScreenState extends State<ClockOutScreen>{
  bool busy=false;
  @override Widget build(BuildContext context){
    final shift=findShift(context.watch<ShiftsCubit>().state,widget.id);
    final job=context.watch<JobsCubit>().state.find(shift?.jobId??'');
    if(shift==null||job==null)return const WorkspacePage(title:'Clock out',children:[EmptyState(title:'Shift unavailable',description:'Return to your shifts.')]);
    final c=Theme.of(context).colorScheme;final now=DateTime.now(),rate=(job.minRate+job.maxRate)/2;
    return WorkspacePage(title:'Clock out',children:[
      JobHeader(job),const SizedBox(height:27),
      CircleAvatar(radius:42,backgroundColor:c.errorContainer,child:Icon(Icons.schedule,size:40,color:c.error)),
      const SizedBox(height:14),Text('End your shift?',textAlign:TextAlign.center,style:Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height:8),const Text('Confirm to finish your simulated shift.',textAlign:TextAlign.center),const SizedBox(height:24),
      SurfaceCard(color:c.primaryContainer,child:Column(children:[
        ListTile(title:const Text('Working time'),trailing:Text(durationText(shift.workedAt(now)))),
        ListTile(title:const Text('Break time'),trailing:Text(durationText(shift.breakAt(now)))),
        ListTile(title:const Text('Estimated earnings'),trailing:Text('€${(shift.workedAt(now).inSeconds/3600*rate).toStringAsFixed(2)}')),
      ])),
    ],footer:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      FilledButton(style:FilledButton.styleFrom(backgroundColor:c.error,foregroundColor:c.onError),onPressed:busy||shift.status!=ShiftStatus.working?null:()async{
        setState(()=>busy=true);final error=await context.read<ShiftsCubit>().action(widget.id,ShiftStatus.completed,hourlyRate:rate);
        if(!mounted)return;if(error==null){Navigator.of(context).pushReplacementNamed(AppRoutes.shiftCompleted,arguments:widget.id);}
        else{setState(()=>busy=false);ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(error)));}
      },child:const Text('Confirm clock out')),
      const SizedBox(height:9),OutlinedButton(onPressed:busy?null:()=>Navigator.pop(context),child:const Text('Cancel')),
    ]));
  }
}
class ShiftCompletedScreen extends StatelessWidget{
  const ShiftCompletedScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final shift=findShift(context.watch<ShiftsCubit>().state,id);
    final job=context.watch<JobsCubit>().state.find(shift?.jobId??'');
    if(job==null||shift==null)return const WorkspacePage(title:'Shift completed',children:[EmptyState(title:'Shift unavailable',description:'Return to your shifts.')]);
    final c=Theme.of(context).colorScheme;
    return WorkspacePage(title:'Shift completed',footer:FilledButton(onPressed:()=>AppNavigation.tab(context,IndexTab.shifts),child:const Text('Back to my shifts')),children:[
      const SizedBox(height:24),Center(child:CircleAvatar(radius:47,backgroundColor:c.primaryContainer,child:Icon(Icons.verified,size:52,color:c.primary))),
      const SizedBox(height:20),Text('Well done!',textAlign:TextAlign.center,style:Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height:7),const Text('Your demo shift has been completed successfully.',textAlign:TextAlign.center),
      const SizedBox(height:24),JobHeader(job,status:'Completed'),const SizedBox(height:14),
      SurfaceCard(color:c.primaryContainer,child:Column(children:[
        ListTile(title:const Text('Total working time'),trailing:Text(durationText(shift.workedAt(shift.end??DateTime.now())))),
        ListTile(title:const Text('Total break time'),trailing:Text(durationText(shift.breakDuration))),
        const Divider(),ListTile(title:const Text('Total earnings'),trailing:Text('€${(shift.finalPay??0).toStringAsFixed(2)}',style:TextStyle(color:c.primary,fontWeight:FontWeight.w700))),
      ])),
    ]);
  }
}
