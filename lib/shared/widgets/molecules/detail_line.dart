import 'package:flutter/material.dart';
class DetailLine extends StatelessWidget {
  const DetailLine(this.icon,this.text,{super.key,this.strong=false});
  final IconData icon;final String text;final bool strong;
  @override
  Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(top:5),child:Row(children:[
    Icon(icon,size:15,color:Theme.of(context).colorScheme.onSurfaceVariant),const SizedBox(width:7),
    Expanded(child:Text(text,style:strong?Theme.of(context).textTheme.titleSmall:Theme.of(context).textTheme.bodySmall)),
  ]));
}
