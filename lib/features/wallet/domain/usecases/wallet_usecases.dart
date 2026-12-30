import '../entities/wallet.dart';
import '../repository/wallet_repository.dart';
class WalletUseCases {
  const WalletUseCases(this.repository);final WalletRepository repository;
  Future<WalletData> load()=>repository.load();
  Future<WalletData> addDemoMethod(String label)=>repository.addDemoMethod(label);
}
