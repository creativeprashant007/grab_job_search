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
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/presentation/widgets/job_card.dart';
import '../../../../shared/widgets/molecules/filter_row.dart';
class BookmarksScreen extends StatefulWidget{
  const BookmarksScreen({super.key});@override State<BookmarksScreen> createState()=>_BookmarksScreenState();
}
class _BookmarksScreenState extends State<BookmarksScreen>{
  String selection='Saved jobs';
  @override Widget build(BuildContext context){
    final data=context.watch<JobsCubit>().state;
    final jobs=data.jobs.where((j)=>data.bookmarks.contains(j.id)).toList();
    final companies=data.jobs.where((j)=>data.savedCompanies.contains(j.company)).toList();
    final seen=<String>{};final unique=companies.where((j)=>seen.add(j.company)).toList();
    return WorkspacePage(title:'My bookmarks',children:[FilterRow(labels:const ['Saved jobs','Saved companies'],selected:selection,onChanged:(v)=>setState(()=>selection=v)),const SizedBox(height:16),
      if(selection=='Saved jobs')...[if(jobs.isEmpty)const EmptyState(title:'No saved jobs',description:'Tap a heart on any job to save it here.',icon:Icons.favorite_border),for(final j in jobs)Padding(padding:const EdgeInsets.only(bottom:10),child:JobCard(job:j))]
      else...[if(unique.isEmpty)const EmptyState(title:'No saved companies',description:'Save companies from their company page.',icon:Icons.business_outlined),for(final j in unique)Padding(padding:const EdgeInsets.only(bottom:10),child:SurfaceCard(onTap:()=>AppNavigation.push<void>(context,AppRoutes.company,args:j.id),child:ListTile(contentPadding:EdgeInsets.zero,leading:AvatarTile(j.company,color:Color(j.colorValue)),title:Text(j.company),subtitle:Text(j.city),trailing:IconButton(onPressed:()=>context.read<JobsCubit>().saveCompany(j.company),icon:const Icon(Icons.favorite)))))]]);
  }
}
