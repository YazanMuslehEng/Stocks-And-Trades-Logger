import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger_stck/Models/deal.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/stock_summary.dart';

class StocksSummaryTradesListWidget extends StatelessWidget {
  final StockSummary summarizedStock;
  const StocksSummaryTradesListWidget({
    super.key,
    required this.summarizedStock,
  });

  Deal parseFirstDeal(List<Stock> tradesList) {
    Stock? firstSell;
    List<Stock> boughtTrades = [];
    double amountPaid = 0.0;
    int totalStocksBought = 0;
    //get the first sell
    for (int i = 0; i < tradesList.length; i++) {
      if (tradesList[i].opType == TransactionType.sell) {
        firstSell = tradesList[i];
        break;
      }
    }
    //get all the buy before the first ever sell
    if (firstSell != null) {
      for (int i = 0; i < tradesList.length; i++) {
        if (tradesList[i].opType == TransactionType.buy &&
            tradesList[i].opDate.isBefore(firstSell.opDate)) {
          boughtTrades.add(tradesList[i]);
        }
      }

      //calculate the total bought stocks and the total money paid for them
      if (boughtTrades.isNotEmpty) {
        for (int i = 0; i < boughtTrades.length; i++) {
          amountPaid +=
              boughtTrades[i].singleShareNetAmount * boughtTrades[i].quantity;
          totalStocksBought += boughtTrades[i].quantity;
        }
        //calculate the avg price
        double avgPrice = amountPaid / totalStocksBought;

        //calcualte the remaining stocks
        int remainingStocks = totalStocksBought - firstSell.quantity ;
        //create deal object
        return Deal(
          stockSymbol: summarizedStock.stockId,
          costPrice: avgPrice,
          sellPrice: firstSell.singleShareNetAmount,
          quantity: firstSell.quantity,
          date: firstSell.opDate,
          remainingStocksAfterDeal: remainingStocks,
        );
      }
    }

    return Deal(
      stockSymbol: summarizedStock.stockId,
      costPrice: 0.0,
      sellPrice: 0.0,
      quantity: 0,
      date: DateTime.now(),
      remainingStocksAfterDeal: 0,
    );
  }

  Deal? parseDeals(List<Stock> tradesList, Deal deal) {
    Deal? parsedDeal = Deal(
      stockSymbol: summarizedStock.stockId,
      costPrice: 0.0,
      sellPrice: 0.0,
      quantity: 0,
      date: DateTime.now(),
      remainingStocksAfterDeal: 0,
    );

    Stock? target;
    List<Stock> boughtTrades = [];
    double amountPaid = 0.0;
    int totalStocksBought = 0;
    /*  
    Procedure : 
    1. get the next sell after the last parsed deal 
    2. get all the buy trades between the 2 dates 
    3.Calcualte the total ammount paid for each of those detected buy trades 
    4.add the previous to the result of ( last avg price * remaining stocks)
    5. calculate the new avg price 
    6. generate the deal object 
    */

    for (int i = 0; i < tradesList.length; i++) {
      if (tradesList[i].opType == TransactionType.sell &&
          tradesList[i].opDate.isAfter(deal.date)) {
        target = tradesList[i];
        print(target.quantity);
        break;
      }
    }

    if (target != null) {
      for (int i = 0; i < tradesList.length; i++) {
        if (tradesList[i].opType == TransactionType.buy &&
            tradesList[i].opDate.isBefore(target.opDate) &&
            (tradesList[i].opDate.isAfter(deal.date) ||
                tradesList[i].opDate.day == deal.date.day)) {
          boughtTrades.add(tradesList[i]);
        }
      }

      //calculate the total bought stocks and the total money paid for them
 
        for (int i = 0; i < boughtTrades.length; i++) {
          amountPaid +=
              boughtTrades[i].singleShareNetAmount * boughtTrades[i].quantity;
          totalStocksBought += boughtTrades[i].quantity;
        }

        totalStocksBought = totalStocksBought + deal.remainingStocksAfterDeal;
        //calculate the avg price
        double previousPaidAmount = deal.costPrice * deal.remainingStocksAfterDeal;

        amountPaid += previousPaidAmount;

        double avgPrice = amountPaid / (totalStocksBought);

        //calcualte the remaining stocks
         int remainingStocks = totalStocksBought - deal.quantity ;
        //create deal object
        parsedDeal = Deal(
          stockSymbol: summarizedStock.stockId,
          costPrice: avgPrice,
          sellPrice: target.singleShareNetAmount,
          quantity: target.quantity,
          date: target.opDate,
          remainingStocksAfterDeal: remainingStocks,
        );
      
    }

    return parsedDeal;
  }

  String getPL(int quantity, double costPrice, double sellPrice) {
    return ((sellPrice - costPrice) * quantity).toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    Deal firstDeal = parseFirstDeal(summarizedStock.tradesList);
    List<Deal> listOfDeals = [];
    listOfDeals.add(firstDeal);
    for (int i = 0; i < summarizedStock.tradesList.length; i++) {
    
      listOfDeals.add(
        parseDeals(summarizedStock.tradesList, listOfDeals.last)!,
      );
    }
    listOfDeals.removeWhere((trade) => trade.quantity == 0);

    return ListView.builder(
      itemCount: listOfDeals.length,
      itemBuilder: (ctx, index) {
        return ListTile(
          contentPadding: EdgeInsets.all(8.0),
          title: Text(
            'Deal Selling Price: ${listOfDeals[index].sellPrice.toStringAsFixed(2)}',
          ),
          subtitle: Text(
            'Deal Avg Price : ${listOfDeals[index].costPrice.toStringAsFixed(2)}\nP/L : ${getPL(listOfDeals[index].quantity, listOfDeals[index].costPrice, listOfDeals[index].sellPrice)}',
          ),
          leading: CircleAvatar(
            child: Text(listOfDeals[index].quantity.toString()),
          ),
          trailing: Text(
            DateFormat('dd-MM-yyyy').format(listOfDeals[index].date),
            style: TextStyle(
              color: Colors.blueGrey,
              fontSize: 16.0,
              fontWeight: FontWeight.w300,
            ),
          ),
        );
      },
    );
  }
}
