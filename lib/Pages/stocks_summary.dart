import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/stock_summary.dart';
import 'package:logger_stck/Widgets/stocks_summary_widget.dart';

class StocksSummary extends StatelessWidget {
  final List<StockSummary> stocksSummaryList;
  final List<Stock> stocksList;

  const StocksSummary({super.key, required this.stocksSummaryList , required this.stocksList});


  @override
  Widget build(BuildContext context) {
    List<StockSummary> stocksSummary = stocksSummaryList.reversed.toList();

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.0,
        mainAxisSpacing: 1.5,
        crossAxisSpacing: 1.5,
      ),
      itemCount: stocksSummary.length,
      itemBuilder: (context, index) {
        return StocksSummaryWidget(stocksSummary: stocksSummary[index], );
      },
    );
  }
}
 