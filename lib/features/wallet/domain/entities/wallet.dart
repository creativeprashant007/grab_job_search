class Transaction {
  const Transaction(this.id,this.company,this.date,this.amount,this.colorValue);
  final String id,company,date;final double amount;final int colorValue;
}
class PaymentMethod {
  const PaymentMethod(this.id,this.label,this.last4);
  final String id,label,last4;
}
class WalletData {
  const WalletData({required this.transactions,required this.methods});
  final List<Transaction> transactions;final List<PaymentMethod> methods;
  double get balance=>transactions.fold<double>(0,(sum,t)=>sum+t.amount);
}
