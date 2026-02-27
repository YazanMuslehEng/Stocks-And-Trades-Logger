import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/stock_summary.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:provider/provider.dart';

class StocksSummary extends StatelessWidget {
  final List<Stock> list;
  const StocksSummary({super.key, required  this.list});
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
    );

    int totalStocksBought = 0;
    int totalStocksSold = 0;

    // Calculate The Total Stocks Bought And Sold

    double totalBoughtAmount = 0.0;
    double totalSoldAmmount = 0.0;

    for (int i = 0; i < stock.length; i++) {
      if (stock[i].opType == TransactionType.buy) {
        //Calculate the total Number of Bought Stocks
        totalStocksBought += stock[i].totalQuantity;

        // calclate the Avg Stock Value for Bought Stocks
        totalBoughtAmount +=
            stock[i].singleShareNetAmount * stock[i].totalQuantity;
      } else {
        //Calculate the total Number of Sold Stocks
        totalStocksSold += stock[i].totalQuantity;
        // calclate the Avg Stock Value for Sold Stocks
        totalSoldAmmount +=
            stock[i].singleShareNetAmount * stock[i].totalQuantity;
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

  @override
  Widget build(BuildContext context) {

    List<StockSummary> stocksSummary = stocksSummaryListGenerator(list);

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3.0,
        mainAxisSpacing: 2.0,
        crossAxisSpacing: 2.0,
      ),
      itemCount: stocksSummary.length,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(border: Border.all(color: Colors.red)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(stocksSummary[index].stockName.toUpperCase()),
              Text(stocksSummary[index].stockId.trim()),
              Text(
                'Stock Statues ${stocksSummary[index].totalStocksBought - stocksSummary[index].totalStocksSold > 0 ? 'Active' : 'Closed'} ',
              ),
              Text(
                'Total Stocks Bought: ${stocksSummary[index].totalStocksBought.toString()}',
              ),
              Text(
                'Total Stocks Sold: ${stocksSummary[index].totalStocksSold.toString()}',
              ),
              Text(
                'Remaing Stocks: ${stocksSummary[index].totalStocksBought - stocksSummary[index].totalStocksSold}',
              ),

              Text(
                'Total Bought Amount : ${stocksSummary[index].totalBoughtAmmount} ${mapCurrency(stocksSummary[index].currency)}',
              ),
              Text(
                'Total Sold Amount : ${stocksSummary[index].totalSoldAmmount} ${mapCurrency(stocksSummary[index].currency)}',
              ),
            ],
          ),
        );
      },
    );
  }
}
