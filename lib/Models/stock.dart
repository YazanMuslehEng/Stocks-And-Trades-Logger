enum TransactionType { 
  buy, 
  sell 
}

enum Currency {
  sar , 
  usd , 
  jod , 
}

class Stock {
  int id ;
  String name;
  String stockId;
  int quantity;
  double singleShareNetAmount;
  TransactionType opType;
  Currency currency;
  DateTime opDate;

  Stock({
    required this.id ,
    required this.name,
    required this.stockId,
    required this.quantity,
    required this.singleShareNetAmount , 
    required this.opType,
    required this.currency,
    required this.opDate,
  });















}
