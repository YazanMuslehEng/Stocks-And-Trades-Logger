import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logger_stck/Models/dataBase.dart';
import 'package:logger_stck/Models/stock.dart';
import 'dart:math';

class Transactions extends ChangeNotifier {
  List<Stock> mList = [];

  List<Stock> generateDummyTrades(int numberOfStocks, int tradesPerStock) {
    final random = Random(42); // fixed seed for reproducibility
    final List<Stock> trades = [];

    final DateTime baseDate = DateTime(2010, 1, 1);
    int globalId = 0;

    for (int s = 0; s < numberOfStocks; s++) {
      final String stockId = "STK_$s";
      final String stockName = "Stock $s";

      int owned = 0;

      for (int t = 0; t < tradesPerStock; t++) {
        bool isBuy = owned == 0 ? true : random.nextBool();

        int quantity = random.nextInt(40) + 1;
        double price = 20 + random.nextDouble() * 180;

        if (!isBuy && quantity > owned) {
          quantity = owned;
        }

        if (isBuy) {
          owned += quantity;
        } else {
          owned -= quantity;
        }

        trades.add(
          Stock(
            id: globalId, // unique ID
            stockId: stockId,
            name: stockName,
            currency: Currency.sar,
            totalQuantity: quantity,
            singleShareNetAmount: price,
            opType: isBuy ? TransactionType.buy : TransactionType.sell,
            opDate: baseDate.add(Duration(days: globalId)), // unique date
          ),
        );

        globalId++;
      }
    }

    return trades;
  }

  Future<void> addnewTransaction(Stock stk) async {
    final TransactionsDataBase mdb = TransactionsDataBase();
    await mdb
        .addNewtransactionToDataBase(stk)
        .whenComplete(() async {
          mList.add(stk);
        })
        .whenComplete(() {
          notifyListeners();
        });
  }

  Future<void> initMemory() async {
    final TransactionsDataBase mdb = TransactionsDataBase();
    mList = await mdb.readTransactions();
    notifyListeners();
  }

  Future<List<Stock>> getAllStocks() async {
   // mList.addAll(generateDummyTrades(300, 5));
    mList.sort((a, b) => a.opDate.compareTo(b.opDate));
    return mList;
  }

  Future<void> deleteTransaction(int id) async {
    final TransactionsDataBase mdb = TransactionsDataBase();
    mdb.deleteTransaction(id);
    mList.removeWhere((element) => element.id == id);
    notifyListeners();
  }

  Future<void> updateTransaction(Stock stk) async {
    final TransactionsDataBase mdb = TransactionsDataBase();
    await mdb.updateTransaction(stk);
    notifyListeners();
  }
}
