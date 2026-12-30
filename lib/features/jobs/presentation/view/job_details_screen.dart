import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../domain/entities/job.dart';
import '../bloc/jobs_cubit.dart';
import '../widgets/job_header.dart';

class JobDetailsScreen extends StatelessWidget{
  const JobDetailsScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final data=context.watch<JobsCubit>().state;final job=data.find(id);
    if(job==null)return const WorkspacePage(title:'Job details',children:[EmptyState(title:'Job unavailable',description:'Return to search and try another job.')]);
    final c=Theme.of(context).colorScheme;final application=data.applications[id];
    return WorkspacePage(title:'Job details',action:BookmarkButton(id),footer:FilledButton(
      onPressed:()=>AppNavigation.push<void>(context,application==null?AppRoutes.apply:AppRoutes.applications,args:application==null?id:null),
      child:Text(application==null?'Apply for this job':'View my application')),children:[
      Container(height:132,padding:const EdgeInsets.all(19),decoration:BoxDecoration(
        gradient:LinearGradient(colors:[Color(job.colorValue),Color(job.colorValue).withValues(alpha:.66)]),borderRadius:BorderRadius.circular(19)),
        child:Row(children:[AvatarTile(job.company,color:Colors.white.withValues(alpha:.20),size:64),const SizedBox(width:14),
          Expanded(child:Text(job.company,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:24,color:Colors.white))),
          const Icon(Icons.work_outline,size:45,color:Colors.white)])),
      const SizedBox(height:14),JobHeader(job,status:application?.name),
      const SizedBox(height:12),SurfaceCard(color:c.primaryContainer,child:Row(children:[
        Icon(Icons.account_balance_wallet_outlined,color:c.primary),const SizedBox(width:12),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(job.pay,style:Theme.of(context).textTheme.titleMedium),
          Text('Estimated earnings: €${job.estimatedPay.toStringAsFixed(2)}',style:Theme.of(context).textTheme.bodySmall)]))])),
      const SizedBox(height:16),if(job.match)SurfaceCard(child:Row(children:[Icon(Icons.verified_outlined,color:c.primary),const SizedBox(width:10),
        const Expanded(child:Text('This job matches your profile and skills.'))])),
      const SizedBox(height:22),SectionHeader('About the company',actionLabel:'View company',onAction:()=>AppNavigation.push<void>(context,AppRoutes.company,args:id)),
      Text('${job.company} is a fictional local employer in this app preview.'),const SizedBox(height:20),
      const SectionHeader('Job overview'),Text(job.description),const SizedBox(height:20),
      const SectionHeader('Key responsibilities'),for(final item in job.responsibilities) Padding(padding:const EdgeInsets.only(top:6),child:Text('•  $item')),
      const SizedBox(height:20),const SectionHeader('Requirements'),const Text('''•  Be punctual and reliable.
•  Communicate well with your team.
•  Be available for the full shift.'''),
    ]);
  }
}
class CompanyScreen extends StatefulWidget {
  const CompanyScreen({super.key,required this.id});final String id;
  @override State<CompanyScreen> createState()=>_CompanyScreenState();
}
class _CompanyScreenState extends State<CompanyScreen>{
  String tab='About';
  @override Widget build(BuildContext context){
    final catalog=context.watch<JobsCubit>().state;final job=catalog.find(widget.id);
    if(job==null)return const WorkspacePage(title:'Company',children:[EmptyState(title:'Company unavailable',description:'Choose another employer.')]);
    final saved=catalog.savedCompanies.contains(job.company);
    return WorkspacePage(title:'Company',action:IconButton(tooltip:'Save company',icon:Icon(saved?Icons.favorite:Icons.favorite_border),onPressed:()=>context.read<JobsCubit>().saveCompany(job.company)),
      footer:FilledButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.job,args:job.id),child:const Text('View job details')),children:[
      Container(height:170,decoration:BoxDecoration(color:Color(job.colorValue),borderRadius:BorderRadius.circular(20)),child:Center(child:AvatarTile(job.company,color:Colors.white.withValues(alpha:.2),size:88))),
      const SizedBox(height:16),Text(job.company,style:Theme.of(context).textTheme.headlineMedium),Text('${job.category} · ${job.city}',style:Theme.of(context).textTheme.bodySmall),
      const SizedBox(height:5),Text('★ ${job.rating} · Sample profile'),const SizedBox(height:16),
      Row(children:[for(final t in ['About','Reviews','Photos'])Expanded(child:Padding(padding:const EdgeInsets.only(right:6),child:ChoiceChip(label:Text(t),selected:t==tab,onSelected:(_)=>setState(()=>tab=t))))]),
      const SizedBox(height:18),
      if(tab=='About')...[
        const SectionHeader('About the company'),Text('${job.company} offers convenient single-day work opportunities. This fictional profile demonstrates the employer information experience.'),
        const SizedBox(height:18),SurfaceCard(child:ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.location_on_outlined),title:const Text('Location'),subtitle:Text(job.address))),
        const SizedBox(height:18),const SectionHeader('What to expect'),for(final label in ['Friendly team environment','Supportive management','Flexible single-day shifts','Future opportunities'])Padding(padding:const EdgeInsets.only(top:8),child:SurfaceCard(child:Row(children:[const Icon(Icons.check_circle_outline),const SizedBox(width:10),Expanded(child:Text(label))]))),
      ]else if(tab=='Reviews')...[
        const SectionHeader('Sample reviews'),for(final t in ['Friendly team and clear instructions.','Great communication throughout the day.'])Padding(padding:const EdgeInsets.only(top:10),child:SurfaceCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('★★★★★'),Text(t)]))),
      ]else const EmptyState(title:'Employer photos',description:'Add employer gallery images through the company API.',icon:Icons.photo_library_outlined),
    ]);
  }
}
