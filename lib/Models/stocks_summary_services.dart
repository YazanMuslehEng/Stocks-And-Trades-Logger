import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/stock_summary.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:provider/provider.dart';

class StocksSummaryServices {


  List<Stock> getStocks(BuildContext context) {
    List<Stock> stocksList = Provider.of<Transactions>(context).mList;
    return stocksList;
  }

  List<String> stocksIDList(List<Stock> stocksList) {
    List<String> dummyListIDs = [stocksList.first.stockId];

    for (int i = 0; i < stocksList.length; i++) {
      if (!dummyListIDs.contains(stocksList[i].stockId)) {
        dummyListIDs.add(stocksList[i].stockId);
      }
    }

    return dummyListIDs;
  }

  StockSummary makeSummaryForThisStock(List<Stock> stock) {
    StockSummary summary = StockSummary(
      currency: Currency.sar,
      stockId: '',
      stockName: '',
      totalStocksBought: 0,
      totalStocksSold: 0,
      totalBoughtAmmount: 0.0,
      totalSoldAmmount: 0.0,
      tradesList: [],
    );

    int totalStocksBought = 0;
    int totalStocksSold = 0;

    // Calculate The Total Stocks Bought And Sold

    double totalBoughtAmount = 0.0;
    double totalSoldAmmount = 0.0;

    for (int i = 0; i < stock.length; i++) {
      if (stock[i].opType == TransactionType.buy) {
        //Calculate the total Number of Bought Stocks
        totalStocksBought += stock[i].quantity;

        // calclate the Avg Stock Value for Bought Stocks
        totalBoughtAmount +=
            stock[i].singleShareNetAmount * stock[i].quantity;
      } else {
        //Calculate the total Number of Sold Stocks
        totalStocksSold += stock[i].quantity;
        // calclate the Avg Stock Value for Sold Stocks
        totalSoldAmmount +=
            stock[i].singleShareNetAmount * stock[i].quantity;
      }

      // Create The Summary Object
      summary = StockSummary(
        currency: stock[i].currency,
        stockName: stock[i].name,
        stockId: stock[i].stockId,
        totalStocksBought: totalStocksBought,
        totalStocksSold: totalStocksSold,
        totalBoughtAmmount: totalBoughtAmount,
        totalSoldAmmount: totalSoldAmmount,
        tradesList: stock,
      );
    }
    return summary;
  }

  List<StockSummary> stocksSummaryListGenerator(List<Stock> stocksList) {
    List<StockSummary> stockSummaryList = [];
    List<List<Stock>> listOfTrades = [];
    List<String> sortedStocksByIdList = stocksIDList(stocksList);

    if (sortedStocksByIdList.isEmpty) {
      return stockSummaryList;
    }

    for (int i = 0; i < sortedStocksByIdList.length; i++) {
      var trade =
          stocksList.where((item) {
            return item.stockId == sortedStocksByIdList[i];
          }).toList();

      listOfTrades.add(trade);
    }

    for (int i = 0; i < listOfTrades.length; i++) {
      stockSummaryList.add(makeSummaryForThisStock(listOfTrades[i]));
    }

    return stockSummaryList;
  }

    String mapCurrency(Currency currency) {
    switch (currency) {
      case Currency.sar:
        return 'SAR';
      case Currency.usd:
        return 'USD';
      case Currency.jod:
        return 'JOD';
    }
  }


}