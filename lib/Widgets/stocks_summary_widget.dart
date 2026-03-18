import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock_summary.dart';
import 'package:logger_stck/Models/stocks_summary_services.dart';
import 'package:logger_stck/Widgets/stocks_summary_trades_list_widget.dart';

class StocksSummaryWidget extends StatelessWidget {
  final StockSummary stocksSummary;


  const StocksSummaryWidget({
    super.key,
    required this.stocksSummary,
 
  });

  double getAvgPrice() {
    return (stocksSummary.totalBoughtAmmount / stocksSummary.totalStocksBought);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        spacing: 1.2,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: ListTile(
              contentPadding: EdgeInsets.all(8.0),
              title: Text(
                stocksSummary.stockName.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(stocksSummary.stockId),
              trailing: SizedBox(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children:
                      (stocksSummary.totalStocksBought -
                                  stocksSummary.totalStocksSold) >
                              0
                          ? [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green,
                              ),
                              child: Text('   '),
                            ),
                            SizedBox(width: 5.0),
                            Text('Active'),
                          ]
                          : [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.deepOrange,
                              ),
                              child: Text('   '),
                            ),
                            SizedBox(width: 5.0),
                            Text('Closed'),
                          ],
                ),
              ),
            ),
          ),
          Expanded(child: Divider(indent: 7.0, endIndent: 7.0)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Remaining Stocks: ',
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text:
                          '${stocksSummary.totalStocksBought - stocksSummary.totalStocksSold}',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ), // Highlighted part
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Avg Price: ',
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text: getAvgPrice().toStringAsFixed(2),
                      style: TextStyle(color: Colors.blue),
                    ),
                    TextSpan(
                      text:
                          ' ${StocksSummaryServices().mapCurrency(stocksSummary.currency)}',
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(8.0),

              height: MediaQuery.of(context).size.height * 0.3,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: StocksSummaryTradesListWidget(
                summarizedStock: stocksSummary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
