import 'package:flutter/material.dart';
class AvatarTile extends StatelessWidget {
  const AvatarTile(this.label,{super.key,this.color = const Color(0xFF075BEA),this.size=46,this.icon});
  final String label;
  final Color color;
  final double size;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    final words=label.trim().split(RegExp(r'\s+')).where((w)=>w.isNotEmpty).toList();
    final initials=words.isEmpty?'G':words.take(2).map((w)=>w[0].toUpperCase()).join();
    return Semantics(label: label, child: Container(width:size,height:size,
      decoration:BoxDecoration(color:color,borderRadius:BorderRadius.circular(size*.28)),
      alignment:Alignment.center,child: icon == null
      ? Text(initials,style:TextStyle(color:Colors.white,fontSize:size*.35,fontWeight:FontWeight.w700))
      : Icon(icon,color:Colors.white,size:size*.49)));
  }
}
