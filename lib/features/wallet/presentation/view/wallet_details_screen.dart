import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../shared/widgets/atoms/avatar_tile.dart';
import '../../../../shared/widgets/atoms/status_pill.dart';
import '../../../../shared/widgets/molecules/empty_state.dart';
import '../../../../shared/widgets/molecules/surface_card.dart';
import '../../../../shared/widgets/organisms/workspace_page.dart';
import '../../domain/entities/wallet.dart';
import '../bloc/wallet_cubit.dart';

class TransactionScreen extends StatelessWidget{
  const TransactionScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final matches=context.watch<WalletCubit>().state.transactions.where((t)=>t.id==id);
    if(matches.isEmpty)return const WorkspacePage(title:'Transaction details',children:[EmptyState(title:'Transaction unavailable',description:'Return to wallet.')]);
    final tx=matches.first;
    return WorkspacePage(title:'Transaction details',children:[
      const SizedBox(height:24),Center(child:AvatarTile(tx.company,color:Color(tx.colorValue),size:72)),const SizedBox(height:20),
      Text('€${tx.amount.toStringAsFixed(2)}',style:Theme.of(context).textTheme.headlineMedium,textAlign:TextAlign.center),const SizedBox(height:8),
      const Center(child:StatusPill('Paid')),const SizedBox(height:24),
      SurfaceCard(child:Column(children:[ListTile(title:const Text('Employer'),trailing:Text(tx.company)),ListTile(title:const Text('Date'),trailing:Text(tx.date)),
        ListTile(title:const Text('Transaction ID'),trailing:Text(tx.id.toUpperCase())),const ListTile(title:Text('Payment type'),trailing:Text('Demo earnings'))])),
    ]);
  }
}
class PaymentMethodScreen extends StatelessWidget{
  const PaymentMethodScreen({super.key,required this.id});final String id;
  @override Widget build(BuildContext context){
    final matches=context.watch<WalletCubit>().state.methods.where((m)=>m.id==id);
    if(matches.isEmpty)return const WorkspacePage(title:'Payment method',children:[EmptyState(title:'Method unavailable',description:'Return to wallet.')]);
    final method=matches.first;
    return WorkspacePage(title:'Payment method',children:[
      SurfaceCard(child:ListTile(leading:const Icon(Icons.account_balance_outlined),title:Text(method.label),subtitle:Text('•••• ${method.last4}'))),
      const SizedBox(height:18),const Text('This is a simulated payment method. No actual bank details are stored or verified.'),
    ]);
  }
}
class AddPaymentScreen extends StatefulWidget{
  const AddPaymentScreen({super.key});
  @override State<AddPaymentScreen> createState()=>_AddPaymentScreenState();
}
class _AddPaymentScreenState extends State<AddPaymentScreen>{
  final label=TextEditingController(text:'Demo bank account');bool saving=false;
  @override void dispose(){label.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>WorkspacePage(title:'Add payment method',children:[
    const SizedBox(height:15),Center(child:CircleAvatar(radius:40,backgroundColor:Theme.of(context).colorScheme.primaryContainer,
      child:const Icon(Icons.account_balance_outlined,size:38))),const SizedBox(height:22),
    Text('Add a demo bank account',style:Theme.of(context).textTheme.headlineSmall,textAlign:TextAlign.center),
    const SizedBox(height:8),const Text('For this prototype only, no IBAN, card number or sensitive financial information is required.',textAlign:TextAlign.center),
    const SizedBox(height:25),TextField(controller:label,maxLength:35,decoration:const InputDecoration(labelText:'Account label')),
    SurfaceCard(child:ListTile(leading:const Icon(Icons.lock_outline),title:const Text('Sample payment details'),subtitle:const Text('•••• 0000 · not a real account'))),
  ],footer:FilledButton(onPressed:saving?null:()async{
    if(label.text.trim().isEmpty)return;setState(()=>saving=true);await context.read<WalletCubit>().addDemoMethod(label.text.trim());if(mounted)Navigator.pop(context);
  },child:const Text('Add demo payment method')));
}
