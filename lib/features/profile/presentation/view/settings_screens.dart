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
import '../../../../core/theme/theme_cubit.dart';
import '../../../session/presentation/bloc/session_bloc.dart';
import '../../../session/presentation/bloc/session_event.dart';
import '../widgets/profile_menu.dart';
import '../../../index/presentation/bloc/index_bloc.dart';
class SettingsScreen extends StatelessWidget{
  const SettingsScreen({super.key});
  @override Widget build(BuildContext context){
    final p=context.watch<ProfileCubit>().state!;final mode=context.watch<ThemeCubit>().state;
    void go(String r,{Object? args})=>AppNavigation.push<void>(context,r,args:args);
    return WorkspacePage(title:'Settings',children:[
      const SectionHeader('Appearance'),const SizedBox(height:10),
      SurfaceCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Theme'),const SizedBox(height:10),Wrap(spacing:8,children:[for(final value in ThemeMode.values)ChoiceChip(label:Text(switch(value){ThemeMode.system=>'System',ThemeMode.light=>'Light',ThemeMode.dark=>'Dark'}),selected:mode==value,onSelected:(_)=>context.read<ThemeCubit>().change(value))])])),
      const SizedBox(height:22),const SectionHeader('Account'),const SizedBox(height:10),
      ProfileMenu('Edit profile',Icons.person_outline,onTap:()=>go(AppRoutes.editProfile)),
      ProfileMenu('Change password',Icons.lock_outline,onTap:()=>go(AppRoutes.helpTopic,args:'Change password')),
      SurfaceCard(padding:EdgeInsets.zero,child:Column(children:[SwitchListTile(title:const Text('Email notifications'),value:p.emailNotifications,onChanged:(v)=>context.read<ProfileCubit>().save(p.copyWith(emailNotifications:v))),const Divider(height:1),SwitchListTile(title:const Text('Push notifications'),value:p.pushNotifications,onChanged:(v)=>context.read<ProfileCubit>().save(p.copyWith(pushNotifications:v)))])),
      const SizedBox(height:22),const SectionHeader('Preferences'),const SizedBox(height:10),
      ProfileMenu('Language',Icons.language,subtitle:'English',onTap:()=>go(AppRoutes.helpTopic,args:'Language')),
      ProfileMenu('Location',Icons.location_on_outlined,subtitle:p.city,onTap:()=>go(AppRoutes.editProfile)),
      const SizedBox(height:12),const SectionHeader('Privacy'),const SizedBox(height:10),
      ProfileMenu('Privacy policy',Icons.privacy_tip_outlined,onTap:()=>go(AppRoutes.helpTopic,args:'Privacy policy')),
      ProfileMenu('Terms of service',Icons.description_outlined,onTap:()=>go(AppRoutes.helpTopic,args:'Terms of service')),
      ProfileMenu('Delete account',Icons.delete_outline,danger:true,onTap:()=>go(AppRoutes.helpTopic,args:'Delete account')),
      const SizedBox(height:12),const SectionHeader('App'),const SizedBox(height:10),const ProfileMenu('Grab Job Search',Icons.info_outline,subtitle:'Development preview'),
    ]);
  }
}
class HelpScreen extends StatefulWidget{
  const HelpScreen({super.key});@override State<HelpScreen> createState()=>_HelpScreenState();
}
class _HelpScreenState extends State<HelpScreen>{
  String query='';
  static const topics={'Frequently asked questions':Icons.quiz_outlined,'Contact support':Icons.support_agent,'Report a problem':Icons.report_problem_outlined,'Safety guidelines':Icons.shield_outlined,'App guide':Icons.menu_book_outlined};
  @override Widget build(BuildContext context)=>WorkspacePage(title:'Help & support',children:[
    TextField(onChanged:(v)=>setState(()=>query=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search for help')),const SizedBox(height:20),
    for(final item in topics.entries.where((e)=>e.key.toLowerCase().contains(query.toLowerCase())))ProfileMenu(item.key,item.value,onTap:()=>AppNavigation.push<void>(context,AppRoutes.helpTopic,args:item.key)),
    if(!topics.keys.any((k)=>k.toLowerCase().contains(query.toLowerCase())))const EmptyState(title:'No results',description:'Try another help topic.'),
  ]);
}
class HelpTopicScreen extends StatelessWidget{
  const HelpTopicScreen({super.key,required this.topic});final String topic;
  @override Widget build(BuildContext context){
    final description=switch(topic){
      'Frequently asked questions'=>'Search for a single-day job, review its requirements and submit an application. You can track your applications and confirmed shifts from your account.',
      'Safety guidelines'=>'Check the employer and job details prior to accepting a shift. If you feel unsafe, leave the area and contact appropriate local support.',
      'App guide'=>'Use Home to find jobs, Shifts to track your work, Wallet to view example earnings, Messages to talk to demo employers, and Profile to manage your preferences.',
      'Contact support'||'Report a problem'=>'The support inbox is available in demo mode. Messages are not sent to a real support team.',
      _=>'This screen is ready for backend integration. No real account or policy changes are performed in this preview.',
    };
    return WorkspacePage(title:topic,children:[SurfaceCard(child:Text(description)),if(topic=='Contact support'||topic=='Report a problem')... [const SizedBox(height:16),FilledButton(onPressed:()=>AppNavigation.tab(context,IndexTab.messages),child:const Text('Open messages'))]]);
  }
}
class LogoutScreen extends StatelessWidget{
  const LogoutScreen({super.key});@override Widget build(BuildContext context)=>WorkspacePage(title:'Log out',children:[
    const SizedBox(height:54),Center(child:CircleAvatar(radius:46,backgroundColor:Theme.of(context).colorScheme.errorContainer,child:Icon(Icons.logout,size:42,color:Theme.of(context).colorScheme.error))),
    const SizedBox(height:24),Text('Are you sure you want to log out?',textAlign:TextAlign.center,style:Theme.of(context).textTheme.headlineSmall),const SizedBox(height:10),const Text('You will need to sign in again to access your account.',textAlign:TextAlign.center),const SizedBox(height:32),
    FilledButton(style:FilledButton.styleFrom(backgroundColor:Theme.of(context).colorScheme.error,foregroundColor:Theme.of(context).colorScheme.onError),onPressed:()=>context.read<SessionBloc>().add(const SessionLoggedOut()),child:const Text('Log out')),const SizedBox(height:12),OutlinedButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),
  ]);
}
class ProfileRecordsScreen extends StatelessWidget{
  const ProfileRecordsScreen({super.key,required this.contracts});final bool contracts;
  @override Widget build(BuildContext context)=>WorkspacePage(title:contracts?'My contracts':'My documents',children:[EmptyState(title:contracts?'No contracts yet':'No documents yet',description:contracts?'Your signed shift agreements will appear here after backend integration.':'Your verified documents will appear here after backend integration.',icon:contracts?Icons.description_outlined:Icons.folder_outlined)]);
}
