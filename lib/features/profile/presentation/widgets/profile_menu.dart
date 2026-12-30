import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
class ProfileMenu extends StatelessWidget {
  const ProfileMenu(this.title,this.icon,{super.key,this.subtitle,this.onTap,this.danger=false,this.trailing});
  final String title;final IconData icon;final String? subtitle;final VoidCallback? onTap;final bool danger;final Widget? trailing;
  @override Widget build(BuildContext context){
    final c=Theme.of(context).colorScheme;
    return Padding(padding:const EdgeInsets.only(bottom:9),child:SurfaceCard(padding:EdgeInsets.zero,
      child:ListTile(onTap:onTap,leading:Icon(icon,color:danger?c.error:c.primary),title:Text(title,style:TextStyle(fontWeight:FontWeight.w600,color:danger?c.error:c.onSurface)),subtitle:subtitle==null?null:Text(subtitle!,style:Theme.of(context).textTheme.bodySmall),trailing:trailing??(onTap!=null?const Icon(Icons.chevron_right):null))));
  }
}
