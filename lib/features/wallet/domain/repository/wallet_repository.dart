import '../entities/wallet.dart';
abstract interface class WalletRepository {Future<WalletData> load();Future<WalletData> addDemoMethod(String label);}
