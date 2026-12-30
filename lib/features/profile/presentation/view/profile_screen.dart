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
import '../widgets/profile_menu.dart';
import '../../../wallet/presentation/bloc/wallet_cubit.dart';
import '../../../shifts/presentation/bloc/shifts_cubit.dart';
import '../../../shifts/domain/entities/shift.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override Widget build(BuildContext context){
    final p=context.watch<ProfileCubit>().state;
    final wallet=context.watch<WalletCubit>().state;
    final completed=context.watch<ShiftsCubit>().state.where((s)=>s.status==ShiftStatus.completed).length;
    final c=Theme.of(context).colorScheme;
    void go(String r)=>AppNavigation.push<void>(context,r);
    if(p==null)return const Center(child:CircularProgressIndicator());
    return WorkspacePage(tab:true,title:'Profile',action:IconButton(tooltip:'Settings',onPressed:()=>go(AppRoutes.settings),icon:const Icon(Icons.settings_outlined)),children:[
      SurfaceCard(color:c.primaryContainer,onTap:()=>go(AppRoutes.editProfile),child:Row(children:[
        AvatarTile(p.name,size:62),const SizedBox(width:14),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(p.name,style:Theme.of(context).textTheme.titleLarge),const Text('Job seeker'),const SizedBox(height:6),Text(p.city,style:Theme.of(context).textTheme.bodySmall)])),const Icon(Icons.chevron_right)])),
      const SizedBox(height:12),
      SurfaceCard(child:Row(children:[
        Expanded(child:_Metric(Icons.work_outline,'$completed','Jobs completed')),
        Expanded(child:_Metric(Icons.star_outline,'4.8','Demo rating')),
        Expanded(child:_Metric(Icons.account_balance_wallet_outlined,'€${wallet.balance.toStringAsFixed(2)}','Earnings')),
      ])),
      const SizedBox(height:24),const SectionHeader('Your account'),const SizedBox(height:10),
      ProfileMenu('My profile',Icons.person_outline,subtitle:'Personal details, skills and experience',onTap:()=>go(AppRoutes.editProfile)),
      ProfileMenu('My availability',Icons.calendar_today_outlined,subtitle:'Set days and preferred working hours',onTap:()=>go(AppRoutes.availability)),
      ProfileMenu('My bookmarks',Icons.favorite_border,subtitle:'Saved jobs and companies',onTap:()=>go(AppRoutes.bookmarks)),
      ProfileMenu('My applications',Icons.assignment_outlined,subtitle:'Track your job applications',onTap:()=>go(AppRoutes.applications)),
      ProfileMenu('Payment & wallet',Icons.account_balance_wallet_outlined,subtitle:'Earnings and payment methods',onTap:()=>go(AppRoutes.wallet)),
      ProfileMenu('My contracts',Icons.description_outlined,subtitle:'Manage work agreements',onTap:()=>go(AppRoutes.contracts)),
      ProfileMenu('Help & support',Icons.help_outline,subtitle:'FAQs and contact support',onTap:()=>go(AppRoutes.help)),
      ProfileMenu('Settings',Icons.settings_outlined,subtitle:'Appearance, notifications and privacy',onTap:()=>go(AppRoutes.settings)),
      ProfileMenu('Log out',Icons.logout,danger:true,onTap:()=>go(AppRoutes.logout)),
    ]);
  }
}
class _Metric extends StatelessWidget{
  const _Metric(this.icon,this.value,this.label);final IconData icon;final String value,label;
  @override Widget build(BuildContext context)=>Column(children:[Icon(icon,color:Theme.of(context).colorScheme.primary),const SizedBox(height:7),Text(value,style:Theme.of(context).textTheme.titleMedium,textAlign:TextAlign.center),Text(label,textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall)]);
}
