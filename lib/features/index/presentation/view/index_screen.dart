import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/index_bloc.dart';
import '../../../home/presentation/view/home_screen.dart';
import '../../../shifts/presentation/view/shifts_screen.dart';
import '../../../wallet/presentation/view/wallet_screen.dart';
import '../../../messages/presentation/view/messages_screen.dart';
import '../../../profile/presentation/view/profile_screen.dart';

class IndexScreen extends StatelessWidget {
  const IndexScreen({super.key});
  static const _pages=[HomeScreen(),ShiftsScreen(),WalletScreen(tab:true),MessagesScreen(),ProfileScreen()];
  static const _labels=['Home','Shifts','Wallet','Messages','Profile'];
  static const _icons=[Icons.home_outlined,Icons.calendar_month_outlined,Icons.account_balance_wallet_outlined,Icons.chat_bubble_outline,Icons.person_outline];
  static const _selected=[Icons.home_rounded,Icons.calendar_month_rounded,Icons.account_balance_wallet_rounded,Icons.chat_bubble_rounded,Icons.person_rounded];
  @override Widget build(BuildContext context)=>BlocBuilder<IndexBloc,IndexTab>(builder:(context,tab){
    void select(int i){FocusManager.instance.primaryFocus?.unfocus();context.read<IndexBloc>().add(IndexTabSelected(IndexTab.values[i]));}
    final body=MediaQuery.removePadding(context:context,removeTop:true,child:IndexedStack(index:tab.index,children:_pages));
    final wide=MediaQuery.sizeOf(context).width>=850;
    return Scaffold(
      body:Column(children:[
        Material(color:Theme.of(context).colorScheme.primaryContainer,child:SafeArea(bottom:false,child:Padding(padding:const EdgeInsets.symmetric(horizontal:12,vertical:5),child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.science_outlined,size:16,color:Theme.of(context).colorScheme.primary),const SizedBox(width:6),Flexible(child:Text('Demo workspace · sample data',style:Theme.of(context).textTheme.bodySmall))])))),
        Expanded(child:wide?Row(children:[NavigationRail(selectedIndex:tab.index,onDestinationSelected:select,labelType:NavigationRailLabelType.all,destinations:[for(var i=0;i<_labels.length;i++)NavigationRailDestination(icon:Icon(_icons[i]),selectedIcon:Icon(_selected[i]),label:Text(_labels[i]))]),const VerticalDivider(width:1),Expanded(child:body)]):body),
      ]),
      bottomNavigationBar:wide?null:NavigationBar(selectedIndex:tab.index,onDestinationSelected:select,destinations:[
        for(var i=0;i<_labels.length;i++)NavigationDestination(icon:Icon(_icons[i]),selectedIcon:Icon(_selected[i]),label:_labels[i])]),
    );
  });
}
