import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/filter_row.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../index/presentation/bloc/index_bloc.dart';
import '../../../profile/presentation/bloc/profile_cubit.dart';
import '../../domain/entities/job.dart';
import '../bloc/jobs_cubit.dart';
import '../widgets/job_card.dart';
import '../widgets/job_header.dart';

class ApplyJobScreen extends StatefulWidget{
  const ApplyJobScreen({super.key,required this.id});final String id;
  @override State<ApplyJobScreen> createState()=>_ApplyJobScreenState();
}
class _ApplyJobScreenState extends State<ApplyJobScreen>{
  bool submitting=false;
  @override Widget build(BuildContext context){
    final job=context.watch<JobsCubit>().state.find(widget.id);final profile=context.watch<ProfileCubit>().state;
    if(job==null)return const WorkspacePage(title:'Apply for job',children:[EmptyState(title:'Job unavailable',description:'Choose another job.')]);
    return WorkspacePage(title:'Apply for job',footer:FilledButton(onPressed:submitting?null:()async{
      setState(()=>submitting=true);
      try{await context.read<JobsCubit>().apply(widget.id);if(!mounted)return;Navigator.of(context).pushReplacementNamed(AppRoutes.submitted,arguments:widget.id);}
      catch(_){if(mounted){setState(()=>submitting=false);ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Unable to apply. Please try again.')));}}
    },child:Text(submitting?'Submitting…':'Confirm application')),children:[
      SurfaceCard(color:Theme.of(context).colorScheme.primaryContainer,child:Column(children:[
        Icon(Icons.task_alt,size:42,color:Theme.of(context).colorScheme.primary),const SizedBox(height:12),Text('Looks like a great match!',style:Theme.of(context).textTheme.titleLarge,textAlign:TextAlign.center),
        const Text('Review your details before submitting your demo application.',textAlign:TextAlign.center)])),
      const SizedBox(height:16),JobHeader(job),
      const SizedBox(height:18),SectionHeader('Your profile',actionLabel:'Edit',onAction:()=>AppNavigation.push<void>(context,AppRoutes.editProfile)),
      SurfaceCard(child:Column(children:[
        ListTile(leading:const Icon(Icons.person_outline),title:const Text('Applicant'),subtitle:Text(profile?.name??'Alex Johnson')),
        ListTile(leading:const Icon(Icons.work_outline),title:const Text('Skills'),subtitle:Text(profile?.skills.join(', ')??'Customer service')),
        ListTile(leading:const Icon(Icons.calendar_month_outlined),title:const Text('Availability'),subtitle:Text(job.dateLabel)),
        ListTile(leading:const Icon(Icons.place_outlined),title:const Text('Location'),subtitle:Text(profile?.city??job.city)),
      ])),
    ]);
  }
}
class ApplicationSubmittedScreen extends StatelessWidget{
  const ApplicationSubmittedScreen({super.key});
  @override Widget build(BuildContext context)=>WorkspacePage(title:'Application submitted',children:[
    const SizedBox(height:30),Center(child:CircleAvatar(radius:49,backgroundColor:Theme.of(context).colorScheme.primaryContainer,child:Icon(Icons.task_alt,size:48,color:Theme.of(context).colorScheme.primary))),
    const SizedBox(height:23),Text('Application submitted!',style:Theme.of(context).textTheme.headlineSmall,textAlign:TextAlign.center),
    const SizedBox(height:9),const Text('Your demo application is now pending. No real employer has been contacted.',textAlign:TextAlign.center),
    const SizedBox(height:25),FilledButton(onPressed:(){Navigator.of(context).popUntil((r)=>r.isFirst);AppNavigation.push<void>(context,AppRoutes.applications);},child:const Text('View my applications')),
    const SizedBox(height:9),OutlinedButton(onPressed:()=>AppNavigation.tab(context,IndexTab.home),child:const Text('Browse more jobs')),
    const SizedBox(height:26),const SectionHeader('What happens next?'),
    for(final t in ['Employer reviews the application','You receive an update','Confirm the shift if selected','Get ready for your shift'])ListTile(leading:Icon(Icons.check_circle_outline,color:Theme.of(context).colorScheme.primary),title:Text(t)),
  ]);
}
class ApplicationsScreen extends StatefulWidget{
  const ApplicationsScreen({super.key});
  @override State<ApplicationsScreen> createState()=>_ApplicationsScreenState();
}
class _ApplicationsScreenState extends State<ApplicationsScreen>{
  String filter='All';
  @override Widget build(BuildContext context){
    final c=context.watch<JobsCubit>().state;
    final list=c.applications.entries.where((e)=>filter=='All'||e.value.label==filter).where((e)=>c.find(e.key)!=null).toList();
    return WorkspacePage(title:'My applications',children:[
      FilterRow(labels:const ['All','Pending','Accepted','Rejected','Expired'],selected:filter,onChanged:(v)=>setState(()=>filter=v)),
      const SizedBox(height:16),if(list.isEmpty)const EmptyState(title:'No applications',description:'Applications in this category will appear here.',icon:Icons.assignment_outlined),
      for(final entry in list)Padding(padding:const EdgeInsets.only(bottom:12),child:JobCard(job:c.find(entry.key)!,status:entry.value.label,showBookmark:false)),
    ]);
  }
}
