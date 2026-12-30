import 'package:flutter/material.dart';
class EmptyState extends StatelessWidget {
  const EmptyState({super.key,required this.title,required this.description,this.icon=Icons.search_off_outlined,this.action});
  final String title,description;final IconData icon;final Widget? action;
  @override
  Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.symmetric(vertical:42,horizontal:12),
    child:Column(children:[
      CircleAvatar(radius:34,backgroundColor:Theme.of(context).colorScheme.primaryContainer,
        child:Icon(icon,color:Theme.of(context).colorScheme.primary,size:30)),
      const SizedBox(height:16),Text(title,style:Theme.of(context).textTheme.titleMedium,textAlign:TextAlign.center),
      const SizedBox(height:6),Text(description,style:Theme.of(context).textTheme.bodySmall,textAlign:TextAlign.center),
      if(action!=null)...[const SizedBox(height:16),action!],
    ]));
}
