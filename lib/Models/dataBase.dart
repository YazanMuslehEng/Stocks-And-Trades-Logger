// ignore_for_file: file_names

import 'package:logger_stck/Models/stock.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TransactionsDataBase {
  //late Database transactionsDataBase ;

  get database async {
    return await initDatabase();
  }

  static Future<Database> initDatabase() async {
    //await deleteDatabase(join(await getDatabasesPath(), 'transactions.db'));

    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, 'transactions.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            stockId INTEGER,
            totalQuantity INTEGER,
            singleShareNetAmount REAL,
            opType TEXT,
            currency TEXT,
            opDate TEXT
          )
        ''');
      },
    );
  }

    Currency getCurrency(String sortedData) {
    switch (sortedData) {
      case 'SAR':
        return Currency.sar;
      case 'USD':
        return Currency.usd;
      case 'JOD':
        return Currency.jod;
      default:
        return Currency.sar;
    }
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

  Future<void> addNewtransactionToDataBase(Stock stk) async {
    final Map<String, dynamic> mappedStock = {
      'name': stk.name,
      'totalQuantity': stk.totalQuantity,
      'singleShareNetAmount': stk.singleShareNetAmount,
      'opType': stk.opType == TransactionType.buy ? 'buy' : 'sell',
      'currency': mapCurrency(stk.currency),
      'opDate': stk.opDate.toIso8601String(),
      'stockId': stk.stockId,
    };
    var db = await database;
    await db.insert('transactions', mappedStock);
  }

  Future<void> updateTransaction(Stock stk) async {
    final Map<String, dynamic> mappedStock = {
      'name': stk.name,
      'totalQuantity': stk.totalQuantity,
      'singleShareNetAmount': stk.singleShareNetAmount,
      'opType': stk.opType == TransactionType.buy ? 'buy' : 'sell',
      'currency': mapCurrency(stk.currency),
      'opDate': stk.opDate.toIso8601String(),
      'stockId': stk.stockId,
    };
    var db = await database;
    await db.update(
      'transactions',
      mappedStock,
      where: 'id = ${stk.id.toString()}',
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }



  Future<List<Stock>> readTransactions() async {
    var db = await database;
    final List<Map<String, dynamic>> listOfTransactions = await db.query(
      'transactions',
    );

    List<Stock> list = [];

    for (int index = 0; index < listOfTransactions.length; index++) {
      list.add(
        Stock(
          id: listOfTransactions[index]['id'],
          name: listOfTransactions[index]['name'],
          totalQuantity: listOfTransactions[index]['totalQuantity'],
          singleShareNetAmount:
              listOfTransactions[index]['singleShareNetAmount'],
          opType:
              listOfTransactions[index]['opType'] == 'buy'
                  ? TransactionType.buy
                  : TransactionType.sell,
          currency: getCurrency(listOfTransactions[index]['currency']),
          opDate: DateTime.parse(listOfTransactions[index]['opDate']),
          stockId: listOfTransactions[index]['stockId'].toString().trim(),
        ),
      );
    }

    return list;
  }

  Future<void> deleteTransaction(int idstk) async {
    var db = await database;
    await db.delete('transactions', where: 'id = ${idstk.toString()}');
  }
}
