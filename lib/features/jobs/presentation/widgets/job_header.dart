import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/job.dart';
import '../bloc/jobs_cubit.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/molecules/detail_line.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/atoms/status_pill.dart';

class JobHeader extends StatelessWidget{
  const JobHeader(this.job,{super.key,this.status});
  final Job job;final String? status;
  @override
  Widget build(BuildContext context)=>SurfaceCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Row(children:[AvatarTile(job.company,color:Color(job.colorValue),size:58),const SizedBox(width:14),
      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(job.title,style:Theme.of(context).textTheme.titleLarge),
        Text(job.company),Text('★ ${job.rating.toStringAsFixed(1)} · Demo employer',style:Theme.of(context).textTheme.bodySmall)])),
      if(status!=null)StatusPill(status!)]),
    const SizedBox(height:12),
    DetailLine(Icons.location_on_outlined,'${job.city} · ${job.distanceKm} km'),
    DetailLine(Icons.calendar_today_outlined,job.dateLabel,strong:true),DetailLine(Icons.schedule_outlined,'${job.time} (${job.hours}h)'),
  ]));
}
class BookmarkButton extends StatelessWidget{
  const BookmarkButton(this.id,{super.key});final String id;
  @override Widget build(BuildContext context){
    final saved=context.select((JobsCubit c)=>c.state.bookmarks.contains(id));
    return IconButton(tooltip:saved?'Remove bookmark':'Save job',onPressed:()=>context.read<JobsCubit>().bookmark(id),
      icon:Icon(saved?Icons.favorite:Icons.favorite_border,color:saved?Theme.of(context).colorScheme.error:null));
  }
}
