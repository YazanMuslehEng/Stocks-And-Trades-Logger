import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/stocks_summary_services.dart';

import 'package:logger_stck/Pages/about_app.dart';
import 'package:logger_stck/Pages/add_edit_trades_page.dart';
import 'package:logger_stck/Pages/monthly_report.dart';
import 'package:logger_stck/Pages/stocks_summary.dart';
import 'package:logger_stck/Widgets/data_table.dart';

/*TODO :
 find a way to laod all transactions on the main page before the system statrs to avoid any slowing down 
 Table sorting must be permanat and not change with each tab change
*/

class MainPage extends StatefulWidget {
   static String routeName = '/homepage';
  final List<Stock> stocksList;
  const MainPage({super.key, required this.stocksList});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  StocksSummaryServices services = StocksSummaryServices();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
  }

  int tabsLength = 5;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabsLength,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          actionsIconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.teal,
          automaticallyImplyLeading: false,
          title: Text(
            'Portfolio'.toUpperCase(),
            style: TextStyle(color: Colors.white),
          ),
          bottom: TabBar(
            automaticIndicatorColorAdjustment: true,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 3,
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white,
            labelStyle: TextStyle(fontWeight: FontWeight.w300),
            unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w100),
            indicatorColor: Colors.amber,
            tabs: [
              Tab(
                text: 'All Trades'.toUpperCase(),
                icon: Icon(Icons.all_inbox),
              ),
              Tab(
                text: 'Monthly Report'.toUpperCase(),
                icon: Icon(Icons.calendar_month),
              ),
              Tab(
                text: 'Stocks Summary'.toUpperCase(),
                icon: Icon(Icons.bar_chart_rounded),
              ),
              Tab(
                text: 'Add New Trade'.toUpperCase(),
                icon: Icon(Icons.add_box_rounded),
              ),
              Tab(text: 'About The App'.toUpperCase(), icon: Icon(Icons.info)),
            ],
          ),
        ),

        body: SafeArea(
          child: TabBarView(
            children:
                widget.stocksList.isEmpty
                    ? [
                      Center(child: CircularProgressIndicator.adaptive()),
                      Center(child: CircularProgressIndicator.adaptive()),
                      Center(child: CircularProgressIndicator.adaptive()),
                      Center(child: CircularProgressIndicator.adaptive()),
                      Center(child: CircularProgressIndicator.adaptive()),
                    ]
                    : [
                      StocksDataTable(stocksList: widget.stocksList),
                      MonthlyReport(),
                      StocksSummary(
                        stocksSummaryList: services.stocksSummaryListGenerator(
                          widget.stocksList,
                        ),
                        stocksList: widget.stocksList,
                      ),
                      AddOrEditTransactions(isEditingStock: false),
                      AboutContent(),
                    ],
          ),
        ),
      ),
    );
  }
}
