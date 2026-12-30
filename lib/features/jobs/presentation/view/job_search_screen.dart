import 'package:flutter/material.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';

class JobSearchScreen extends StatefulWidget {
  const JobSearchScreen({super.key,required this.args});final SearchArgs args;
  @override State<JobSearchScreen> createState()=>_JobSearchScreenState();
}
class _JobSearchScreenState extends State<JobSearchScreen>{
  late final TextEditingController query,city;
  DateTime? date;
  final recent=<String>['Barista','Restaurant Assistant','Waiter','Retail Assistant'];
  @override void initState(){super.initState();query=TextEditingController(text:widget.args.query);city=TextEditingController(text:widget.args.city);date=widget.args.date;}
  @override void dispose(){query.dispose();city.dispose();super.dispose();}
  void search(){if(query.text.trim().isNotEmpty&&!recent.contains(query.text.trim()))setState(()=>recent.insert(0,query.text.trim()));
    AppNavigation.push<void>(context,AppRoutes.results,args:SearchArgs(query:query.text.trim(),city:city.text.trim(),date:date,category:widget.args.category));}
  @override Widget build(BuildContext context)=>WorkspacePage(title:'Job search',children:[
    SurfaceCard(color:Theme.of(context).colorScheme.primaryContainer,padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      Text('What job are you looking for?',style:Theme.of(context).textTheme.titleMedium),const SizedBox(height:9),
      TextField(controller:query,decoration:const InputDecoration(hintText:'Job title, company or skill',prefixIcon:Icon(Icons.search)),onSubmitted:(_)=>search()),
      const SizedBox(height:17),Text('Where do you want to work?',style:Theme.of(context).textTheme.titleMedium),const SizedBox(height:9),
      TextField(controller:city,decoration:const InputDecoration(hintText:'Lisbon, Portugal',prefixIcon:Icon(Icons.location_on_outlined))),
      const SizedBox(height:17),Text('When do you want to work?',style:Theme.of(context).textTheme.titleMedium),const SizedBox(height:9),
      SurfaceCard(onTap:()async{final chosen=await showDatePicker(context:context,initialDate:date??DateTime.now(),firstDate:DateTime.now().subtract(const Duration(days:1)),lastDate:DateTime.now().add(const Duration(days:365)));if(chosen!=null&&mounted)setState(()=>date=chosen);},
        child:Row(children:[const Icon(Icons.calendar_today_outlined),const SizedBox(width:10),Expanded(child:Text(date==null?'Any date':'${date!.day}/${date!.month}/${date!.year}')),
          if(date!=null)IconButton(icon:const Icon(Icons.close,size:18),onPressed:()=>setState(()=>date=null))])),
      const SizedBox(height:18),FilledButton(onPressed:search,child:const Text('Search jobs')),
    ])),
    const SizedBox(height:23),SectionHeader('Recent searches',actionLabel:'Clear all',onAction:()=>setState(recent.clear)),
    for(final item in recent) ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.history),title:Text(item),
      subtitle:Text(city.text,style:Theme.of(context).textTheme.bodySmall),onTap:(){query.text=item;search();},
      trailing:IconButton(onPressed:()=>setState(()=>recent.remove(item)),icon:const Icon(Icons.close,size:18))),
    const SizedBox(height:22),const SectionHeader('Popular searches'),const SizedBox(height:12),
    Wrap(spacing:8,runSpacing:8,children:[for(final label in ['Barista','Waiter','Kitchen Assistant','Retail','Events','Delivery']) ActionChip(label:Text(label),onPressed:(){query.text=label;search();})]),
  ]);
}
