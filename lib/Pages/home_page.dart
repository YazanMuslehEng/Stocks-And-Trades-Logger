import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:logger_stck/Widgets/data_table.dart';
import 'package:provider/provider.dart';

//TODO 

// re-code so that the data is loaded at the start , and any edit or add or delete wont 
//cause the system to load everything from the beggining 
// when  loading the system must show loading screen , hopefuly one that shows percentage of loading or etc


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool isfirstLoad = true;
  late final Transactions tempoClass;
  late List<Stock> stocksList;


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (isfirstLoad) {
      tempoClass = context.watch<Transactions>();
      tempoClass.initMemory();
      isfirstLoad = false;
    }
  }

  Stream<List<Stock>> streamTrades(
   
    int chunkSize,
  ) async* {
    List<Stock> allTrades = await tempoClass.getAllStocks();
   
    for (int i = 0; i < allTrades.length; i += chunkSize) {
      final end =
          (i + chunkSize > allTrades.length) ? allTrades.length : i + chunkSize;
      yield allTrades.sublist(0, end);
      await Future.delayed(Duration(milliseconds: 1)); // allow frame render
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Stock>>(
      stream: streamTrades(50),
      builder: (context, snapshot) {

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }

      
        if (snapshot.connectionState == ConnectionState.done) {
          return StocksDataTable(stocksList: snapshot.data!);
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        return SizedBox(child: Image(image: AssetImage('images/anna.jpg')));
      },
    );
  
  }
}

