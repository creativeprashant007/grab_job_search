import 'package:flutter/material.dart';
class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key,this.title,required this.children,this.action,this.footer,this.tab=false});
  final String? title;final List<Widget> children;final Widget? action,footer;final bool tab;
  @override
  Widget build(BuildContext context) {
    final content=SafeArea(top:tab,bottom:!tab,child:Center(child:ConstrainedBox(
      constraints:const BoxConstraints(maxWidth:680),
      child:Column(children:[
        Expanded(child:ListView(padding:const EdgeInsets.fromLTRB(20,16,20,24),
          keyboardDismissBehavior:ScrollViewKeyboardDismissBehavior.onDrag,
          children:[if(tab&&title!=null)...[Row(children:[Expanded(child:Text(title!,style:Theme.of(context).textTheme.headlineSmall)),if(action!=null)action!]),const SizedBox(height:18)],...children])),
        if(footer!=null) Padding(padding:const EdgeInsets.fromLTRB(20,8,20,14),child:SizedBox(width:double.infinity,child:footer!)),
      ]))));
    return tab?content:Scaffold(appBar:AppBar(title:Text(title??''),actions:[if(action!=null)action!]),body:content);
  }
}
