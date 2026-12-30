import 'package:flutter/material.dart';
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title,{super.key,this.subtitle,this.actionLabel,this.onAction});
  final String title;
  final String? subtitle,actionLabel;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context)=>Row(crossAxisAlignment:CrossAxisAlignment.center,children:[
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(title,style:Theme.of(context).textTheme.titleLarge),
      if(subtitle!=null) Padding(padding:const EdgeInsets.only(top:3),child:Text(subtitle!,style:Theme.of(context).textTheme.bodySmall)),
    ])),
    if(actionLabel!=null) TextButton(onPressed:onAction,child:Text(actionLabel!))
  ]);
}
