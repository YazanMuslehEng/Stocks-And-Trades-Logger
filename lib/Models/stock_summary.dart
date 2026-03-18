import 'package:logger_stck/Models/stock.dart';

class StockSummary {
  final String stockId;
  final String stockName;
  final int totalStocksBought;
  final int totalStocksSold;
  final double totalBoughtAmmount;
  final double totalSoldAmmount;
  final List<Stock> tradesList;
  final Currency currency;

  StockSummary({
    required this.currency,
    required this.totalBoughtAmmount,
    required this.totalSoldAmmount,
    required this.totalStocksBought,
    required this.totalStocksSold,
    required this.stockId,
    required this.stockName,
    required this.tradesList,
  });
}
