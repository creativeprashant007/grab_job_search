import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/filter_row.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_card.dart';
import '../../domain/entities/shift.dart';
import '../bloc/shifts_cubit.dart';

class ShiftsScreen extends StatefulWidget{
  const ShiftsScreen({super.key});
  @override State<ShiftsScreen> createState()=>_ShiftsScreenState();
}
class _ShiftsScreenState extends State<ShiftsScreen>{
  String selected='Upcoming';
  bool matches(Shift s,String tab)=>switch(tab){
    'Upcoming'=>[ShiftStatus.upcoming,ShiftStatus.working,ShiftStatus.onBreak].contains(s.status),
    'Pending'=>s.status==ShiftStatus.pending,'Completed'=>s.status==ShiftStatus.completed,
    _=>s.status==ShiftStatus.cancelled};
  @override Widget build(BuildContext context){
    final shifts=context.watch<ShiftsCubit>().state;final jobs=context.watch<JobsCubit>().state;
    final list=shifts.where((s)=>matches(s,selected)).toList();final c=Theme.of(context).colorScheme;
    return WorkspacePage(tab:true,title:'My shifts',action:IconButton(tooltip:'My applications',onPressed:()=>AppNavigation.push<void>(context,AppRoutes.applications),icon:const Icon(Icons.assignment_outlined)),
      children:[
        Row(children:[for(final pair in [('Upcoming',Icons.calendar_month_outlined),('Pending',Icons.schedule),('Completed',Icons.check_circle_outline)])
          Expanded(child:Padding(padding:const EdgeInsets.only(right:6),child:SurfaceCard(onTap:()=>setState(()=>selected=pair.$1),
            color:selected==pair.$1?c.primary:c.primaryContainer,padding:const EdgeInsets.symmetric(horizontal:5,vertical:13),
            child:Column(children:[Icon(pair.$2,color:selected==pair.$1?c.onPrimary:c.primary),const SizedBox(height:5),
              Text('${shifts.where((s)=>matches(s,pair.$1)).length}',style:TextStyle(fontWeight:FontWeight.w700,fontSize:21,color:selected==pair.$1?c.onPrimary:c.onPrimaryContainer)),
              Text(pair.$1,textAlign:TextAlign.center,style:TextStyle(fontSize:11,fontWeight:FontWeight.w600,color:selected==pair.$1?c.onPrimary:c.onPrimaryContainer))]))))]),
        const SizedBox(height:18),FilterRow(labels:const ['Upcoming','Pending','Completed','Cancelled'],selected:selected,onChanged:(v)=>setState(()=>selected=v)),
        const SizedBox(height:20),SectionHeader('$selected shifts'),
        const SizedBox(height:12),
        if(list.isEmpty)const EmptyState(title:'No shifts here',description:'When you have shifts in this category they will appear here.',icon:Icons.calendar_today_outlined),
        for(final shift in list)if(jobs.find(shift.jobId)!=null)Padding(padding:const EdgeInsets.only(bottom:12),child:JobCard(
          job:jobs.find(shift.jobId)!,status:shift.status.label,showBookmark:false,
          onTap:()=>AppNavigation.push<void>(context,AppRoutes.shift,args:shift.id),
          footer:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
            Text(shift.finalPay!=null?'€${shift.finalPay!.toStringAsFixed(2)} earned':shift.status==ShiftStatus.pending?'Waiting for employer approval':'Estimated €${jobs.find(shift.jobId)!.estimatedPay.toStringAsFixed(2)}',style:Theme.of(context).textTheme.bodySmall),
            const SizedBox(height:8),
            if(matches(shift,'Upcoming'))Row(children:[
              Expanded(child:OutlinedButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.shift,args:shift.id),child:const Text('Details'))),const SizedBox(width:9),
              Expanded(child:FilledButton(onPressed:()=>AppNavigation.push<void>(context,shift.status==ShiftStatus.upcoming?AppRoutes.directions:AppRoutes.activeShift,args:shift.id),child:Text(shift.status==ShiftStatus.upcoming?'Directions':'Open shift'))),
            ])else OutlinedButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.shift,args:shift.id),child:const Text('View details'))
          ]))),
        if(selected=='Upcoming')...[
          const SizedBox(height:6),SectionHeader('Pending applications',actionLabel:'See all',onAction:()=>setState(()=>selected='Pending')),
          Text('${shifts.where((s)=>s.status==ShiftStatus.pending).length} shifts awaiting approval',style:Theme.of(context).textTheme.bodySmall),
        ]
      ]);
  }
}
