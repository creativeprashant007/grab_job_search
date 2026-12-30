import '../../domain/entities/wallet.dart';
import '../../domain/repository/wallet_repository.dart';
import '../data_sources/wallet_dummy_data_source.dart';
class WalletRepositoryImpl implements WalletRepository{
  WalletRepositoryImpl(this.source);final WalletDummyDataSource source;
  @override Future<WalletData> load()async=>source.load();
  @override Future<WalletData> addDemoMethod(String label)async=>source.add(label);
}
