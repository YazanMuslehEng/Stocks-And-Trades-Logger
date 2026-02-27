import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:logger_stck/Pages/monthly_report.dart';
import 'package:logger_stck/Pages/stocks_summary.dart';
import 'package:provider/provider.dart';

// TODO
/*
this is the reports page 
all trades are collected relative to their stock ID 
the summary must show : 
1. Number of Bought Stocks 
2.Number Of Sold Stocks 
3. Profit or loss 
4.current Avg Price 

Challenges : 

1. to have a correct view , its wrong to calculate the entire stocks since the start ,
we need a way to flag that this deal is has closed or is still active , and create cycles 

2.add a chart that shows the active stock trades and their percentage 
3. add a chart that shows the monthly P/L 
4.add a top or bottom navigation bar with the following options (so far) : 
a. stocks summary 
b. monthly P/L

*/

class ReportsAndAnalytics extends StatefulWidget {
  const ReportsAndAnalytics({super.key});

  @override
  State<ReportsAndAnalytics> createState() => _ReportsAndAnalyticsState();
}

class _ReportsAndAnalyticsState extends State<ReportsAndAnalytics> {
  late List<Stock> stocksList;

  List<Stock> getStocks(BuildContext context) {
    List<Stock> stocksList = Provider.of<Transactions>(context).mList;
    return stocksList;
  }

  @override
  void initState() {
   
    super.initState();
  }

  @override
  void didChangeDependencies() {
     stocksList = getStocks(context);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Reports And Analytics'),
          centerTitle: true,

          bottom: TabBar(
            tabs: [Tab(text: 'Stocks Summary'), Tab(text: 'Monthly P/L')],
          ),
        ),
        body: TabBarView(
          children: [StocksSummary(list: stocksList), MonthlyReport()],
        ),
      ),
    );
  }
}
