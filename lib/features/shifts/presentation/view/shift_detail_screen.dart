import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_header.dart';
import '../../domain/entities/shift.dart';
import '../bloc/shifts_cubit.dart';

Shift? findShift(List<Shift> shifts,String id){for(final shift in shifts){if(shift.id==id)return shift;}return null;}

class ShiftDetailScreen extends StatelessWidget{
  const ShiftDetailScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final shift=findShift(context.watch<ShiftsCubit>().state,id);
    final job=context.watch<JobsCubit>().state.find(shift?.jobId??'');
    if(shift==null||job==null)return const WorkspacePage(title:'Shift details',children:[EmptyState(title:'Shift unavailable',description:'Return to your shifts.')]);
    final canWork=[ShiftStatus.upcoming,ShiftStatus.working,ShiftStatus.onBreak].contains(shift.status);
    return WorkspacePage(title:'Shift details',footer:canWork?FilledButton.icon(
      onPressed:()=>AppNavigation.push<void>(context,shift.status==ShiftStatus.upcoming?AppRoutes.directions:AppRoutes.activeShift,args:id),icon:const Icon(Icons.navigation_outlined),
      label:Text(shift.status==ShiftStatus.upcoming?'Get directions':'Open active shift')):null,
      children:[
        JobHeader(job,status:shift.status.label),const SizedBox(height:14),
        SurfaceCard(color:Theme.of(context).colorScheme.primaryContainer,child:ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.account_balance_wallet_outlined),
          title:Text(job.pay,style:Theme.of(context).textTheme.titleMedium),subtitle:Text(shift.finalPay==null?'Estimated earnings €${job.estimatedPay.toStringAsFixed(2)}':'Total earnings €${shift.finalPay!.toStringAsFixed(2)}'))),
        const SizedBox(height:20),const SectionHeader('Job description'),Text(job.description),
        const SizedBox(height:20),const SectionHeader('Responsibilities'),for(final item in job.responsibilities)Padding(padding:const EdgeInsets.only(top:5),child:Text('• $item')),
        const SizedBox(height:23),OutlinedButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.company,args:job.id),child:const Text('View company')),
        if(canWork&&shift.status==ShiftStatus.upcoming)...[const SizedBox(height:9),OutlinedButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.activeShift,args:id),child:const Text('Open demo check-in'))],
      ]);
  }
}
