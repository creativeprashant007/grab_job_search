import 'package:flutter/material.dart';
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({super.key,required this.child,this.onTap,this.padding=const EdgeInsets.all(15),this.color});
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final c=Theme.of(context).colorScheme;
    return Material(color:color??c.surface,shape:RoundedRectangleBorder(
      borderRadius:BorderRadius.circular(16),side:BorderSide(color:color == null?c.outlineVariant:Colors.transparent)),
      clipBehavior:Clip.antiAlias,child:InkWell(onTap:onTap,child:Padding(padding:padding,child:child)));
  }
}
