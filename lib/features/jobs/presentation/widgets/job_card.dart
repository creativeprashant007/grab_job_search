import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/atoms/status_pill.dart';
import '../../../../shared/widgets/molecules/detail_line.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../domain/entities/job.dart';
import '../bloc/jobs_cubit.dart';

class JobCard extends StatelessWidget{
  const JobCard({super.key,required this.job,this.status,this.footer,this.onTap,this.showBookmark=true,this.match=false});
  final Job job;final String? status;final Widget? footer;final VoidCallback? onTap;final bool showBookmark,match;
  @override
  Widget build(BuildContext context){
    final saved=context.select((JobsCubit c)=>c.state.bookmarks.contains(job.id));
    final scheme=Theme.of(context).colorScheme;
    return SurfaceCard(onTap:onTap??()=>AppNavigation.push<void>(context,AppRoutes.job,args:job.id),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
          AvatarTile(job.company,color:Color(job.colorValue),size:48),const SizedBox(width:12),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text(job.title,style:Theme.of(context).textTheme.titleMedium,maxLines:2,overflow:TextOverflow.ellipsis),
            Text(job.company,style:Theme.of(context).textTheme.bodySmall),
            DetailLine(Icons.location_on_outlined,'${job.city} · ${job.distanceKm} km'),
            DetailLine(Icons.calendar_today_outlined,job.dateLabel,strong:true),
            DetailLine(Icons.schedule_outlined,'${job.time} · ${job.hours}h'),
          ])),
          if(showBookmark) IconButton(visualDensity:VisualDensity.compact,tooltip:saved?'Remove bookmark':'Save job',
            onPressed:()=>context.read<JobsCubit>().bookmark(job.id),
            icon:Icon(saved?Icons.favorite:Icons.favorite_border,color:saved?scheme.error:scheme.onSurfaceVariant)),
        ]),
        const SizedBox(height:11),
        Row(children:[StatusPill(status??(match&&job.match?'Profile match':'Single day')),
          const Spacer(),Flexible(child:Text(job.pay,textAlign:TextAlign.right,style:TextStyle(fontWeight:FontWeight.w700,fontSize:13,color:scheme.onSurface)))]),
        if(footer!=null)...[const Divider(height:20),footer!],
      ]));
  }
}
