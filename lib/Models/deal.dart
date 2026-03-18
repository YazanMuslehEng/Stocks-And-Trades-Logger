class Deal {
  final String stockSymbol;
  final double costPrice;
  final double sellPrice;
  final int quantity;
  final DateTime date;
  final int remainingStocksAfterDeal ; 

  Deal({
    required this.stockSymbol,
    required this.costPrice,
    required this.sellPrice,
    required this.quantity,
    required this.date,
    required this.remainingStocksAfterDeal
  });
}
