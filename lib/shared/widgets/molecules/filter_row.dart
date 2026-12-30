import 'package:flutter/material.dart';
class FilterRow extends StatelessWidget {
  const FilterRow({super.key,required this.labels,required this.selected,required this.onChanged});
  final List<String> labels;final String selected;final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context)=>SingleChildScrollView(scrollDirection:Axis.horizontal,
    child:Row(children:[for(final label in labels) Padding(padding:const EdgeInsets.only(right:8),
      child:ChoiceChip(label:Text(label),selected:label==selected,
        showCheckmark:false,onSelected:(_)=>onChanged(label),
        labelStyle:TextStyle(fontWeight:FontWeight.w600,fontSize:12,color:label==selected?Theme.of(context).colorScheme.onPrimary:Theme.of(context).colorScheme.onSurface),
        selectedColor:Theme.of(context).colorScheme.primary,backgroundColor:Theme.of(context).colorScheme.surface,
        side:BorderSide(color:label==selected?Colors.transparent:Theme.of(context).colorScheme.outlineVariant),
        shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(11))))]));
}
