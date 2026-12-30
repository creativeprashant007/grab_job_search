import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/wallet.dart';
import '../../domain/usecases/wallet_usecases.dart';
class WalletCubit extends Cubit<WalletData> {
  WalletCubit(this.useCases):super(const WalletData(transactions:[],methods:[]));final WalletUseCases useCases;
  Future<void> load()async{final s=await useCases.load();if(!isClosed)emit(s);}
  Future<void> addDemoMethod(String label)async{final s=await useCases.addDemoMethod(label);if(!isClosed)emit(s);}
}
