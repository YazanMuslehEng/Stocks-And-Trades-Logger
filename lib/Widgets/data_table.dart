// ignore: file_names

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Widgets/alert_dialog.dart';
import 'package:logger_stck/Widgets/operation_widget.dart';

class StocksDataTable extends StatefulWidget {
  final List<Stock> stocksList;

  const StocksDataTable({super.key, required this.stocksList});

  @override
  State<StocksDataTable> createState() => _StocksDataTableState();
}

class _StocksDataTableState extends State<StocksDataTable> {
  bool sorterFlag = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: TweenAnimationBuilder<double>(
        duration: Duration(milliseconds: 1000),
        tween: Tween(begin: 0, end: MediaQuery.of(context).size.height),
        builder: (BuildContext context, double value, Widget? child) {
          return SizedBox(
            height: value,
            width: MediaQuery.of(context).size.width,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(6),
              scrollDirection: Axis.vertical,
              child: DataTable(
                showCheckboxColumn: false,
                columnSpacing: 12,
                headingTextStyle: TextStyle(
                  fontSize: 14.0,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                ),
                columns: [
                  DataColumn(numeric: false, label: Text('Stock ID')),
                  DataColumn(label: Text('Name')),
                  DataColumn(
                    label: Text(
                      'Transaction Type',
                      style: TextStyle(overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  DataColumn(
                    tooltip: 'Stock Quantity',
                    label: Text('Qty'),
                    onSort: (columnIndex, ascending) {
                      if (sorterFlag) {
                        widget.stocksList.sort(
                          (a, b) => a.totalQuantity.compareTo(b.totalQuantity),
                        );
                      } else {
                        widget.stocksList.sort(
                          (a, b) => b.totalQuantity.compareTo(a.totalQuantity),
                        );
                      }
                      setState(() {
                        sorterFlag = !sorterFlag;
                      });
                    },
                  ),
                  DataColumn(
                    tooltip: 'Stock Price Per Share',
                    onSort: (columnIndex, ascending) {
                      if (sorterFlag) {
                        widget.stocksList.sort(
                          (a, b) => a.singleShareNetAmount.compareTo(
                            b.singleShareNetAmount,
                          ),
                        );
                      } else {
                        widget.stocksList.sort(
                          (a, b) => b.singleShareNetAmount.compareTo(
                            a.singleShareNetAmount,
                          ),
                        );
                      }
                      setState(() {
                        sorterFlag = !sorterFlag;
                      });
                    },
                    label: Text('Price'),
                  ),
                  DataColumn(label: Text('Currency')),
                  DataColumn(
                    onSort: (columnIndex, ascending) {
                      if (sorterFlag) {
                        widget.stocksList.sort(
                          (a, b) => a.opDate.compareTo(b.opDate),
                        );
                      } else {
                        widget.stocksList.sort(
                          (a, b) => b.opDate.compareTo(a.opDate),
                        );
                      }
                      setState(() {
                        sorterFlag = !sorterFlag;
                      });
                    },

                    label: Text('Date'),
                  ),
                  DataColumn(label: Text('Action')),
                ],
                rows: List<DataRow>.generate(widget.stocksList.length, (index) {
                  return DataRow(
                    selected: false,
                    onLongPress: () {},

                    cells: [
                      DataCell(Text(widget.stocksList[index].stockId)),
                      DataCell(
                        Text(
                          widget.stocksList[index].name.toUpperCase(),
                          style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          widget.stocksList[index].opType.name.toUpperCase(),
                          style: TextStyle(
                            color:
                                widget.stocksList[index].opType ==
                                        TransactionType.buy
                                    ? Colors.red
                                    : Colors.green,
                          ),
                        ),
                      ),
                      DataCell(
                        Text(widget.stocksList[index].totalQuantity.toString()),
                      ),
                      DataCell(
                        Text(
                          widget.stocksList[index].singleShareNetAmount
                              .toStringAsFixed(2),
                        ),
                      ),
                      DataCell(
                        Text(
                          widget.stocksList[index].currency.name.toUpperCase(),
                        ),
                      ),
                      DataCell(
                        Text(
                          DateFormat(
                            'dd-MM-yyyy',
                          ).format(widget.stocksList[index].opDate),
                        ),
                      ),
                      DataCell(
                        Row(
                          children: [
                            IconButton(
                              onPressed: () async {
                                await showDialog(
                                  context: context,
                                  builder: (cv) {
                                    return StockDeleteAlertDialog(
                                      stock: widget.stocksList[index],
                                    );
                                  },
                                );
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                            IconButton(
                              onPressed: () async {
                                showBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.transparent,
                                  builder: (buildContext) {
                                    return OperationWidget(
                                      stock: widget.stocksList[index],
                                    );
                                  },
                                );
                              },
                              icon: Icon(Icons.edit),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }
}
