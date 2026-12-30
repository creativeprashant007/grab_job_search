import '../../domain/entities/wallet.dart';
class WalletDummyDataSource {
  final List<PaymentMethod> _methods=[const PaymentMethod('bank1','Bank account','6789')];
  final List<Transaction> _transactions=const [
    Transaction('t1','Alfama Coffee','26 Dec 2026',88,0xFF16795C),
    Transaction('t2','Swift Lisbon','20 Dec 2026',112,0xFF303D55),
    Transaction('t3','Rose & Bean','18 Dec 2026',88,0xFFC43E79),
    Transaction('t4','Lume Studio','15 Dec 2026',162,0xFF8D6147),
  ];
  WalletData load()=>WalletData(transactions:_transactions,methods:List.unmodifiable(_methods));
  WalletData add(String label){_methods.add(PaymentMethod('bank${_methods.length+1}',label,'0000'));return load();}
}
