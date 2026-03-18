import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:logger_stck/Pages/main_page.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

//TO-DO
void main() async {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const MyApp());
}

final Transactions transactions = Transactions();
Stream<List<Stock>> streamTrades(int chunkSize) async* {
  await transactions.initMemory();
  List<Stock> allTrades = await transactions.getAllStocks();

  for (int i = 0; i < allTrades.length; i += chunkSize) {
    final end =
        (i + chunkSize > allTrades.length) ? allTrades.length : i + chunkSize;
    yield allTrades.sublist(0, end);
    await Future.delayed(Duration(milliseconds: 1)); // allow frame render
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => Transactions())],
      child: MaterialApp(
        
        title: 'Stocks Logger',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: StreamBuilder(
          stream: streamTrades(100),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }

            if (!snapshot.hasData) {
              return Center(child: CircularProgressIndicator());
            }

            if (snapshot.connectionState == ConnectionState.done && snapshot.hasData) {
              if(snapshot.data!.isEmpty){
                return Image(image: AssetImage('images/anna.jpg'), );
              }
              return MainPage(stocksList: snapshot.data! ,);
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            return Container();
          },
        ),
      ),
    );
  }
}
