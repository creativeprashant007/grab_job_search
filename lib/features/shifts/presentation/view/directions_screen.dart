import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_header.dart';
import '../bloc/shifts_cubit.dart';
import '../widgets/route_preview.dart';
import 'shift_detail_screen.dart';

class DirectionsScreen extends StatefulWidget {
  const DirectionsScreen({super.key,required this.id});final String id;
  @override State<DirectionsScreen> createState()=>_DirectionsScreenState();
}
class _DirectionsScreenState extends State<DirectionsScreen>{
  int selected=0;
  @override Widget build(BuildContext context){
    final shift=findShift(context.watch<ShiftsCubit>().state,widget.id);
    final job=context.watch<JobsCubit>().state.find(shift?.jobId??'');
    if(job==null)return const WorkspacePage(title:'Directions',children:[EmptyState(title:'Location unavailable',description:'Return to your shifts.')]);
    return WorkspacePage(title:'Get directions',footer:FilledButton.icon(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.activeShift,args:widget.id),icon:const Icon(Icons.location_on_outlined),label:const Text('Continue to demo check-in')),children:[
      const RoutePreview(),const SizedBox(height:8),Text('Illustrative route only · no live map or ETA',style:Theme.of(context).textTheme.bodySmall,textAlign:TextAlign.center),
      const SizedBox(height:16),JobHeader(job),const SizedBox(height:12),SurfaceCard(child:ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.location_on_outlined),title:const Text('Work address'),subtitle:Text(job.address))),
      const SizedBox(height:18),Text('Travel options',style:Theme.of(context).textTheme.titleMedium),const SizedBox(height:10),
      for(final item in [(Icons.directions_car_outlined,'By car'),(Icons.directions_transit_outlined,'Public transport'),(Icons.directions_walk,'On foot')].indexed)
        Padding(padding:const EdgeInsets.only(bottom:9),child:SurfaceCard(onTap:()=>setState(()=>selected=item.$1),color:selected==item.$1?Theme.of(context).colorScheme.primaryContainer:null,
          child:Row(children:[Icon(item.$2.$1),const SizedBox(width:13),Expanded(child:Text(item.$2.$2)),
            Icon(selected==item.$1?Icons.radio_button_checked:Icons.radio_button_unchecked,color:Theme.of(context).colorScheme.primary)]))),
      const SizedBox(height:12),const Text('Map integration and real travel calculations will be supplied by your backend and mapping provider.'),
    ]);
  }
}
