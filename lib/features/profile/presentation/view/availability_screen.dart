import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../domain/entities/worker_profile.dart';
import '../bloc/profile_cubit.dart';
class AvailabilityScreen extends StatefulWidget{
  const AvailabilityScreen({super.key});@override State<AvailabilityScreen> createState()=>_AvailabilityScreenState();
}
class _AvailabilityScreenState extends State<AvailabilityScreen>{
  late WorkerProfile p;late Set<String> days;late String start,end;late bool last,flex;bool saving=false;
  static const weekdays=['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'];
  final hours=List.generate(24,(i)=>'${i.toString().padLeft(2,'0')}:00');
  @override void initState(){super.initState();p=context.read<ProfileCubit>().state!;days={...p.days};start=p.startTime;end=p.endTime;last=p.lastMinute;flex=p.flexLocation;}
  Future<void> save()async{
    if(start==end){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Choose different start and end times.')));return;}
    setState(()=>saving=true);await context.read<ProfileCubit>().save(p.copyWith(days:{...days},startTime:start,endTime:end,lastMinute:last,flexLocation:flex));if(mounted)Navigator.pop(context);
  }
  @override Widget build(BuildContext context)=>WorkspacePage(title:'My availability',footer:FilledButton(onPressed:saving?null:save,child:const Text('Save availability')),children:[
    Text('Tell us when you can work so we can recommend the right shifts.',style:Theme.of(context).textTheme.bodyMedium),const SizedBox(height:22),const SectionHeader('Available days'),const SizedBox(height:12),
    for(final day in weekdays)Padding(padding:const EdgeInsets.only(bottom:6),child:SurfaceCard(padding:EdgeInsets.zero,child:CheckboxListTile(title:Text(day),value:days.contains(day),onChanged:(v)=>setState(()=>v==true?days.add(day):days.remove(day))))),
    const SizedBox(height:20),const SectionHeader('Preferred working hours'),const SizedBox(height:12),
    Row(children:[Expanded(child:DropdownButtonFormField<String>(initialValue:start,isExpanded:true,decoration:const InputDecoration(labelText:'Start'),items:[for(final time in hours)DropdownMenuItem(value:time,child:Text(time))],onChanged:(v)=>setState(()=>start=v!))),const SizedBox(width:12),Expanded(child:DropdownButtonFormField<String>(initialValue:end,isExpanded:true,decoration:const InputDecoration(labelText:'End'),items:[for(final time in hours)DropdownMenuItem(value:time,child:Text(time))],onChanged:(v)=>setState(()=>end=v!)))]),
    if(end.compareTo(start)<0)const Padding(padding:EdgeInsets.only(top:8),child:Text('End time is on the following day.')),
    const SizedBox(height:22),const SectionHeader('Additional preferences'),const SizedBox(height:10),
    SurfaceCard(padding:EdgeInsets.zero,child:Column(children:[SwitchListTile(title:const Text('Last-minute shifts'),value:last,onChanged:(v)=>setState(()=>last=v)),const Divider(height:1),SwitchListTile(title:const Text('Flexible work locations'),value:flex,onChanged:(v)=>setState(()=>flex=v))])),
  ]);
}
