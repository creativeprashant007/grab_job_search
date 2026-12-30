import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/filter_row.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../domain/entities/job.dart';
import '../bloc/jobs_cubit.dart';
import '../widgets/job_card.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key,required this.args});final SearchArgs args;
  @override State<SearchResultsScreen> createState()=>_SearchResultsScreenState();
}
class _SearchResultsScreenState extends State<SearchResultsScreen>{
  late final TextEditingController query;
  String day='Any date',sort='Most relevant';
  late String category;
  double minRate=0;
  @override void initState(){super.initState();query=TextEditingController(text:widget.args.query);category=widget.args.category;}
  @override void dispose(){query.dispose();super.dispose();}
  List<Job> filter(List<Job> jobs){
    final q=query.text.trim().toLowerCase();
    final now=DateTime.now(),today=DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
    final list=jobs.where((j){
      final match=q.isEmpty||'${j.title} ${j.company} ${j.category}'.toLowerCase().contains(q);
      final city=widget.args.city.trim().toLowerCase();
      final date=widget.args.date;
      final dayMatch=day=='Any date'?date==null||DateUtils.isSameDay(j.date,date):day=='Today'?DateUtils.isSameDay(j.date,now):day=='Tomorrow'?DateUtils.isSameDay(j.date,today.add(const Duration(days:1))):j.date.isBefore(today.add(const Duration(days:7)))&&!j.date.isBefore(today);
      return match&&(city.isEmpty||j.city.toLowerCase().contains(city))&&(category.isEmpty||j.category==category)&&dayMatch&&j.maxRate>=minRate;
    }).toList();
    if(sort=='Highest pay')list.sort((a,b)=>b.maxRate.compareTo(a.maxRate));
    if(sort=='Nearest')list.sort((a,b)=>a.distanceKm.compareTo(b.distanceKm));
    return list;
  }
  Future<void> filters()async{
    var selected=category;var rate=minRate;
    final result=await showModalBottomSheet<bool>(context:context,isScrollControlled:true,builder:(ctx)=>StatefulBuilder(builder:(ctx,setModal)=>SafeArea(child:Padding(
      padding:const EdgeInsets.all(22),child:Column(mainAxisSize:MainAxisSize.min,crossAxisAlignment:CrossAxisAlignment.stretch,children:[
        Text('Filter jobs',style:Theme.of(ctx).textTheme.headlineSmall),const SizedBox(height:16),
        DropdownButtonFormField<String>(initialValue:selected,decoration:const InputDecoration(labelText:'Category'),
          items:[for(final item in ['','Restaurant','Retail','Delivery','Events','Other'])DropdownMenuItem(value:item,child:Text(item.isEmpty?'All categories':item))],
          onChanged:(v)=>setModal(()=>selected=v??'')),
        const SizedBox(height:16),Text('Minimum hourly rate: €${rate.toStringAsFixed(0)}'),
        Slider(value:rate,min:0,max:16,divisions:16,onChanged:(v)=>setModal(()=>rate=v)),
        FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Apply filters'))])))));
    if(result==true&&mounted)setState((){category=selected;minRate=rate;});
  }
  @override Widget build(BuildContext context){
    final results=filter(context.watch<JobsCubit>().state.jobs);
    return WorkspacePage(title:'Search results',children:[
      TextField(controller:query,onChanged:(_)=>setState((){}),decoration:InputDecoration(hintText:'Search jobs',prefixIcon:const Icon(Icons.search),
        suffixIcon:IconButton(onPressed:(){query.clear();setState((){});},icon:const Icon(Icons.close)))),
      const SizedBox(height:9),Row(children:[Icon(Icons.location_on_outlined,color:Theme.of(context).colorScheme.primary),const SizedBox(width:5),
        Expanded(child:Text(widget.args.city.isEmpty?'All locations':widget.args.city)),
        TextButton(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.search,args:SearchArgs(query:query.text,city:widget.args.city,category:category)),child:const Text('Change'))]),
      Row(children:[Expanded(child:FilterRow(labels:const ['Any date','Today','Tomorrow','This week'],selected:day,onChanged:(v)=>setState(()=>day=v))),
        IconButton(tooltip:'Filters',onPressed:filters,icon:const Icon(Icons.tune))]),
      if(category.isNotEmpty||minRate>0)Padding(padding:const EdgeInsets.only(top:8),child:Text('Filters: ${category.isEmpty?'All categories':category} · €${minRate.toStringAsFixed(0)}+',style:Theme.of(context).textTheme.bodySmall)),
      const SizedBox(height:15),Row(children:[Expanded(child:Text('${results.length} single-day jobs',style:Theme.of(context).textTheme.titleMedium)),
        DropdownButton<String>(value:sort,underline:const SizedBox(),items:[for(final s in ['Most relevant','Highest pay','Nearest'])DropdownMenuItem(value:s,child:Text(s,style:Theme.of(context).textTheme.bodySmall))],
          onChanged:(v)=>setState(()=>sort=v??sort))]),
      const SizedBox(height:9),
      if(results.isEmpty)const EmptyState(title:'No jobs found',description:'Change your keywords, dates or filters to see more jobs.'),
      for(final job in results)Padding(padding:const EdgeInsets.only(bottom:12),child:JobCard(job:job)),
    ]);
  }
}
