import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../domain/entities/worker_profile.dart';
import '../bloc/profile_cubit.dart';
class EditProfileScreen extends StatefulWidget{
  const EditProfileScreen({super.key});
  @override State<EditProfileScreen> createState()=>_EditProfileScreenState();
}
class _EditProfileScreenState extends State<EditProfileScreen>{
  final form=GlobalKey<FormState>();late final WorkerProfile initial;
  late final TextEditingController name,email,phone,city,about;
  late final List<String> skills;late final List<Experience> experience;
  bool saving=false;
  @override void initState(){super.initState();initial=context.read<ProfileCubit>().state!;name=TextEditingController(text:initial.name);email=TextEditingController(text:initial.email);phone=TextEditingController(text:initial.phone);city=TextEditingController(text:initial.city);about=TextEditingController(text:initial.about);skills=[...initial.skills];experience=[...initial.experience];}
  @override void dispose(){for(final c in [name,email,phone,city,about]){c.dispose();}super.dispose();}
  Future<void> save()async{
    if(!(form.currentState?.validate()??false))return;setState(()=>saving=true);
    await context.read<ProfileCubit>().save(initial.copyWith(name:name.text.trim(),email:email.text.trim(),phone:phone.text.trim(),city:city.text.trim(),about:about.text.trim(),skills:[...skills],experience:[...experience]));
    if(mounted){Navigator.of(context).pop();}
  }
  Future<void> addSkill()async{
    var value='';final result=await showDialog<String>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Add skill'),content:TextField(autofocus:true,onChanged:(v)=>value=v,decoration:const InputDecoration(hintText:'e.g. Customer service')),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Cancel')),FilledButton(onPressed:()=>Navigator.pop(ctx,value.trim()),child:const Text('Add'))]));
    if(mounted&&result!=null&&result.isNotEmpty&&!skills.contains(result))setState(()=>skills.add(result));
  }
  Future<void> addExperience()async{
    var role='',company='',period='';final result=await showDialog<Experience>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Add work experience'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[TextField(onChanged:(v)=>role=v,decoration:const InputDecoration(labelText:'Job title')),const SizedBox(height:8),TextField(onChanged:(v)=>company=v,decoration:const InputDecoration(labelText:'Company')),const SizedBox(height:8),TextField(onChanged:(v)=>period=v,decoration:const InputDecoration(labelText:'Dates'))])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Cancel')),FilledButton(onPressed:(){if(role.trim().isNotEmpty&&company.trim().isNotEmpty)Navigator.pop(ctx,Experience(role.trim(),company.trim(),period.trim(),0xFF075BEA));},child:const Text('Add'))]));
    if(mounted&&result!=null)setState(()=>experience.add(result));
  }
  Widget field(String label,TextEditingController controller,{int lines=1,bool required=false,TextInputType? keyboard})=>Padding(padding:const EdgeInsets.only(bottom:14),child:TextFormField(controller:controller,maxLines:lines,keyboardType:keyboard,decoration:InputDecoration(labelText:label,alignLabelWithHint:lines>1),validator:required?(value)=>value==null||value.trim().isEmpty?'Required':null:null));
  @override Widget build(BuildContext context)=>WorkspacePage(title:'Edit profile',footer:FilledButton(onPressed:saving?null:save,child:Text(saving?'Saving…':'Save profile')),children:[
    Center(child:AvatarTile(name.text,size:82)),const SizedBox(height:25),const SectionHeader('Personal information'),const SizedBox(height:14),
    Form(key:form,child:Column(children:[field('Full name',name,required:true),field('Email address',email,required:true,keyboard:TextInputType.emailAddress),field('Phone number',phone,keyboard:TextInputType.phone),field('Location',city,required:true),field('About me',about,lines:4)])),
    const SectionHeader('Skills'),const SizedBox(height:10),
    Wrap(spacing:8,runSpacing:8,children:[for(final skill in skills)InputChip(label:Text(skill),onDeleted:()=>setState(()=>skills.remove(skill))),ActionChip(avatar:const Icon(Icons.add,size:18),label:const Text('Add skill'),onPressed:addSkill)]),
    const SizedBox(height:24),SectionHeader('Work experience',actionLabel:'Add',onAction:addExperience),const SizedBox(height:8),
    for(final e in experience)Padding(padding:const EdgeInsets.only(bottom:8),child:SurfaceCard(child:ListTile(contentPadding:EdgeInsets.zero,leading:AvatarTile(e.company,color:Color(e.colorValue)),title:Text(e.role),subtitle:Text('${e.company} · ${e.period}'),trailing:IconButton(tooltip:'Remove',onPressed:()=>setState(()=>experience.remove(e)),icon:const Icon(Icons.close))))),
    const SizedBox(height:12),OutlinedButton.icon(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.documents),icon:const Icon(Icons.folder_outlined),label:const Text('Documents')),
  ]);
}
