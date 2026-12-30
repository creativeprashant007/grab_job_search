import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_navigation.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/atoms/status_pill.dart';
import '../../../../shared/widgets/molecules/section_header.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../domain/entities/wallet.dart';
import '../bloc/wallet_cubit.dart';

class WalletScreen extends StatelessWidget{
  const WalletScreen({super.key,this.tab=false});final bool tab;
  @override Widget build(BuildContext context)=>BlocBuilder<WalletCubit,WalletData>(builder:(context,data){
    return WorkspacePage(tab:tab,title:tab?'Wallet':'Payment & wallet',children:[
      Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(
        gradient:const LinearGradient(colors:[Color(0xFF075BEA),Color(0xFF0346B8)],begin:Alignment.topLeft,end:Alignment.bottomRight),
        borderRadius:BorderRadius.circular(22)),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const Row(children:[Icon(Icons.account_balance_wallet_outlined,color:Colors.white),SizedBox(width:9),Text('Total earnings',style:TextStyle(color:Colors.white70,fontWeight:FontWeight.w600))]),
          const SizedBox(height:14),Text('€${data.balance.toStringAsFixed(2)}',style:const TextStyle(color:Colors.white,fontSize:34,fontWeight:FontWeight.w700)),
          const SizedBox(height:8),const Text('Sample balance · EUR',style:TextStyle(color:Colors.white70)),
        ])),
      const SizedBox(height:24),const SectionHeader('Payment methods'),const SizedBox(height:13),
      for(final method in data.methods)Padding(padding:const EdgeInsets.only(bottom:10),child:SurfaceCard(onTap:()=>AppNavigation.push<void>(context,AppRoutes.paymentMethod,args:method.id),
        child:Row(children:[AvatarTile(method.label,icon:Icons.account_balance_outlined,color:const Color(0xFF075BEA),size:42),const SizedBox(width:12),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(method.label,style:Theme.of(context).textTheme.titleMedium),Text('•••• ${method.last4}',style:Theme.of(context).textTheme.bodySmall)])),
          if(method==data.methods.first)const StatusPill('Primary'),const SizedBox(width:6),const Icon(Icons.chevron_right)]))),
      OutlinedButton.icon(onPressed:()=>AppNavigation.push<void>(context,AppRoutes.addPayment),icon:const Icon(Icons.add_circle_outline),label:const Text('Add payment method')),
      const SizedBox(height:22),const SectionHeader('Transaction history'),const SizedBox(height:12),
      for(final tx in data.transactions)Padding(padding:const EdgeInsets.only(bottom:10),child:SurfaceCard(onTap:()=>AppNavigation.push<void>(context,AppRoutes.transaction,args:tx.id),
        child:Row(children:[AvatarTile(tx.company,color:Color(tx.colorValue),size:44),const SizedBox(width:12),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(tx.company,style:Theme.of(context).textTheme.titleMedium),Text(tx.date,style:Theme.of(context).textTheme.bodySmall)])),
          Column(crossAxisAlignment:CrossAxisAlignment.end,children:[Text('+ €${tx.amount.toStringAsFixed(2)}',style:TextStyle(color:Theme.of(context).brightness==Brightness.dark?const Color(0xFF79E2B1):const Color(0xFF087B50),fontWeight:FontWeight.w700)),const StatusPill('Paid')]),
        ]))),
    ]);
  });
}
