import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:logger_stck/Pages/main_page.dart';

import 'package:provider/provider.dart';


//TODO : Fix the saving of empty trades , the validator must validate all then saving is possible.


class AddOrEditTransactions extends StatefulWidget {
  final Stock? stock;
  final bool isEditingStock;
  const AddOrEditTransactions({
    super.key,
    this.stock,
    required this.isEditingStock,
  });

  @override
  State<AddOrEditTransactions> createState() => _AddOrEditTransactionsState();
}

class _AddOrEditTransactionsState extends State<AddOrEditTransactions> {
  late final Stock stock;

  bool hasEnteredTradedStocksTotalNumber = false;
  bool hasEnteredAvgPriceForTradedStocks = false;
  bool hasEnteredTotalOrderValue = false;

  final TextEditingController nameTextEditingController =
      TextEditingController();
  final TextEditingController stockIDTextEditingController =
      TextEditingController();
  final TextEditingController stockTotalQntyTextEditingController =
      TextEditingController();
  final TextEditingController stockPerShareCostTextEditingController =
      TextEditingController();
  final TextEditingController orderTotalValueController =
      TextEditingController();
  final TextEditingController dateController = TextEditingController();

  bool isSavingData = false;

  final Map<String, FocusNode> focusNodes = {
    'name': FocusNode(),
    'stockID': FocusNode(),
    'stockTotalQnty': FocusNode(),
    'stockPerShareCost': FocusNode(),
    'orderTotalValue': FocusNode(),
    'date': FocusNode(),
  };

  String getTotalValue() {
    double totalorder = stock.singleShareNetAmount * stock.quantity;

    return totalorder.toStringAsFixed(2);
  }

  double doubleParser(String p) {
    double? parser = double.tryParse(p.trim());
    if (parser == null) {
      return 0.00;
    }
    return parser;
  }

  int intParser(String p) {
    int? parser = int.tryParse(p.trim());
    if (parser == null) {
      return 0;
    }
    return parser;
  }

  void updateAvgPriceWithTotalNumberOfTradedStocksAndTotalOrderValue() {
    int parsedQnty = intParser(stockTotalQntyTextEditingController.text);
    double totalVal = doubleParser(orderTotalValueController.text);

    double mAvgPrice = totalVal / parsedQnty;
    stockPerShareCostTextEditingController.text = mAvgPrice.toStringAsFixed(2);
  }

  void updateTotalOrderValueWithAvgPriceAndTotalNumberOfTradedStocks() {
    int parsedQnty = intParser(stockTotalQntyTextEditingController.text);
    double mAvgPrice = doubleParser(
      stockPerShareCostTextEditingController.text,
    );
    double totalVal = mAvgPrice * parsedQnty;
    orderTotalValueController.text = totalVal.toStringAsFixed(2);
  }

  void updateFields(
    bool hasEnteredAvgPriceForTradedStocks,
    bool hasEnteredTotalOrderValue,
    bool hasEnteredTradedStocksTotalNumber,
  ) {
    if (hasEnteredAvgPriceForTradedStocks &&
        hasEnteredTradedStocksTotalNumber) {
      setState(() {
        updateTotalOrderValueWithAvgPriceAndTotalNumberOfTradedStocks();
      });
    }

    if (hasEnteredTotalOrderValue && hasEnteredTradedStocksTotalNumber) {
      setState(() {
        updateAvgPriceWithTotalNumberOfTradedStocksAndTotalOrderValue();
      });
    }
  }

  void addNewTrade(Stock stock, BuildContext context) async {
    await Provider.of<Transactions>(
      context,
      listen: false,
    ).addnewTransaction(stock).whenComplete(() {
      Future.delayed(Duration(milliseconds: 500));
      if (context.mounted) {
        Navigator.pushNamed(context, MainPage.routeName);
      }
    });
  }

  @override
  void initState() {
    stock =
        widget.stock ??
        Stock(
          currency: Currency.sar,
          opDate: DateTime(2050, 1, 1),
          opType: TransactionType.buy,
          id: 0,
          name: '',
          stockId: '',
          quantity: 0,
          singleShareNetAmount: 0.0,
        );

    if (widget.isEditingStock) {
      nameTextEditingController.text = stock.name;
      stockTotalQntyTextEditingController.text = stock.quantity.toString();
      stockPerShareCostTextEditingController.text =
          stock.singleShareNetAmount.toString();
      stockIDTextEditingController.text = stock.stockId;
      orderTotalValueController.text = getTotalValue();
      dateController.text = DateFormat('dd-MM-yyyy').format(stock.opDate);
    }

    if (!widget.isEditingStock) {
      focusNodes['stockTotalQnty']!.addListener(() {
        if (!focusNodes['stockTotalQnty']!.hasFocus) {
          if (stockTotalQntyTextEditingController.text.isNotEmpty) {
            hasEnteredTradedStocksTotalNumber = true;
            updateFields(
              hasEnteredAvgPriceForTradedStocks,
              hasEnteredTotalOrderValue,
              hasEnteredTradedStocksTotalNumber,
            );
          }
        }
      });

      focusNodes['name']!.addListener(() {
        if (!focusNodes['name']!.hasFocus) {
          focusNodes['stockID']!.requestFocus();
        }
      });

      focusNodes['stockID']!.addListener(() {
        if (!focusNodes['stockID']!.hasFocus) {
          focusNodes['stockTotalQnty']!.requestFocus();
        }
      });

      focusNodes['stockTotalQnty']!.addListener(() {
        if (!focusNodes['stockTotalQnty']!.hasFocus) {
          focusNodes['orderTotalValue']!.requestFocus();
        }
      });

      focusNodes['stockPerShareCost']!.addListener(() {
        if (!focusNodes['stockPerShareCost']!.hasFocus) {
          if (stockPerShareCostTextEditingController.text.isNotEmpty &&
              doubleParser(stockPerShareCostTextEditingController.text) > 0) {
            hasEnteredAvgPriceForTradedStocks = true;
            updateFields(
              hasEnteredAvgPriceForTradedStocks,
              hasEnteredTotalOrderValue,
              hasEnteredTradedStocksTotalNumber,
            );

            hasEnteredTradedStocksTotalNumber = false;
            hasEnteredAvgPriceForTradedStocks = false;
            hasEnteredTotalOrderValue = false;
            focusNodes['orderTotalValue']!.requestFocus();
          }
        }
      });

      focusNodes['orderTotalValue']!.addListener(() {
        if (!focusNodes['orderTotalValue']!.hasFocus) {
          if (orderTotalValueController.text.isNotEmpty &&
              doubleParser(orderTotalValueController.text) > 0) {
            hasEnteredTotalOrderValue = true;
            updateFields(
              hasEnteredAvgPriceForTradedStocks,
              hasEnteredTotalOrderValue,
              hasEnteredTradedStocksTotalNumber,
            );

            hasEnteredTradedStocksTotalNumber = false;
            hasEnteredAvgPriceForTradedStocks = false;
            hasEnteredTotalOrderValue = false;
          }
        }
      });
    }

    super.initState();
  }

  @override
  void dispose() {
    nameTextEditingController.dispose();
    stockTotalQntyTextEditingController.dispose();
    stockPerShareCostTextEditingController.dispose();
    dateController.dispose();
    orderTotalValueController.dispose();
    stockIDTextEditingController.dispose();
    focusNodes.forEach((key, node) => node.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double pageWidth = MediaQuery.of(context).size.width;
    final double pageHeight = MediaQuery.of(context).size.height;
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: !widget.isEditingStock ? FloatingActionButton.extended(
        onPressed: () {
          Stock createdStock = Stock(
            currency: stock.currency,
            opDate: stock.opDate,
            opType: stock.opType,
            id: 0,
            name: nameTextEditingController.text.trim(),
            stockId: stockIDTextEditingController.text.trim(),
            quantity: intParser(
              stockTotalQntyTextEditingController.text.trim(),
            ),
            singleShareNetAmount: doubleParser(
              stockPerShareCostTextEditingController.text.trim(),
            ),
          );

          addNewTrade(createdStock, context);
        },
        label: Text('Save'),
      ) : null,
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: pageWidth,
              height: widget.isEditingStock ? pageHeight * 0.75 : pageHeight,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      focusNode: focusNodes['name'],

                      decoration: InputDecoration(
                        helperText: 'Stock Name',
                        hintText: 'Enter Stock Name',
                      ),

                      controller: nameTextEditingController,
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a Valid Stock Name';
                        }
                        return null;
                      },
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      focusNode: focusNodes['stockID'],
                      decoration: InputDecoration(
                        helperText: 'Stock ID',
                        hintText: 'Enter Stock ID',
                      ),
                      controller: stockIDTextEditingController,
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a valid Stock ID';
                        }

                        return null;
                      },
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: DropdownMenu(
                            initialSelection: stock.opType,

                            label: Text('Transaction Type'),
                            onSelected: (value) {
                              setState(() {
                                stock.opType = value!;
                              });
                            },
                            dropdownMenuEntries:
                                <DropdownMenuEntry<TransactionType>>[
                                  DropdownMenuEntry(
                                    value: TransactionType.buy,
                                    label: 'BUY',
                                  ),
                                  DropdownMenuEntry(
                                    value: TransactionType.sell,
                                    label: 'SELL',
                                  ),
                                ],
                          ),
                        ),
                        Expanded(
                          child: DropdownMenu(
                            initialSelection: stock.currency,

                            label: Text('Currency'),
                            onSelected: (value) {
                              setState(() {
                                stock.currency = value!;
                              });
                            },
                            dropdownMenuEntries: <DropdownMenuEntry<Currency>>[
                              DropdownMenuEntry(
                                value: Currency.sar,
                                label: 'SAR',
                              ),
                              DropdownMenuEntry(
                                value: Currency.usd,
                                label: 'USD',
                              ),
                              DropdownMenuEntry(
                                value: Currency.jod,
                                label: 'JOD',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: stockTotalQntyTextEditingController,

                      focusNode: focusNodes['stockTotalQnty'],
                      validator: (String? value) {
                        if (value == null ||
                            value.isEmpty ||
                            int.tryParse(value) == null) {
                          return 'Please enter a valid Quantity Value';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        helperText:
                            stock.opType == TransactionType.buy
                                ? 'Bought Stock Total Quantity'
                                : 'Bought Stock Total Quantity',
                        hintText:
                            stock.opType == TransactionType.buy
                                ? 'Enter Bought Stock Total Quantity'
                                : 'Enter Sold Stock Total Quantity',
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: orderTotalValueController,
                      focusNode: focusNodes['orderTotalValue'],
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        helperText:
                            stock.opType == TransactionType.buy
                                ? 'Bought Stock Total Net Order Value'
                                : 'Sold Stock Total Net Order Value',
                        hintText:
                            stock.opType == TransactionType.buy
                                ? 'Enter Bought Stock Total Net Order Value'
                                : 'Enter Sold Stock Total Net Order Value',
                      ),
                      validator: (String? value) {
                        if (value == null ||
                            value.isEmpty ||
                            double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }

                        return null;
                      },
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: stockPerShareCostTextEditingController,
                      focusNode: focusNodes['stockPerShareCost'],
                      validator: (String? value) {
                        if (value == null ||
                            value.isEmpty ||
                            double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }

                        return null;
                      },
                      decoration: InputDecoration(
                        helperText: 'Stock Single Share Net Amount',
                        hintText: 'Enter Stock Single Share Net Amount',
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      width: pageWidth,
                      height: pageHeight * 0.05,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(border: Border.all()),

                      child: Row(
                        children: [
                          Expanded(
                            child: IconButton(
                              onPressed: () async {
                                final DateTime? mDate = await showDatePicker(
                                  context: context,
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2200),
                                  initialDate: DateTime.now(),
                                  cancelText: 'Cancel',
                                  confirmText: 'Confirm',
                                  helpText: 'Select Date',
                                  initialDatePickerMode: DatePickerMode.day,
                                );
                                setState(() {
                                  if (mDate != null) {
                                    dateController.text = DateFormat(
                                      'dd-MM-yyyy',
                                    ).format(mDate);

                                    stock.opDate = mDate;
                                  }
                                });
                              },
                              icon: Icon(
                                Icons.calendar_month,
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          Expanded(
                            child: TextFormField(
                              readOnly: true,
                              controller: dateController,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return 'Date Was Not Selected';
                                }

                                return null;
                              },
                              decoration: InputDecoration(
                                helperText: 'Date of Transaction',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: pageHeight * 0.02),

                  widget.isEditingStock
                      ? Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,

                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (formKey.currentState!.validate()) {
                                    Stock stk = Stock(
                                      id: widget.isEditingStock ? stock.id : 0,
                                      currency: stock.currency,
                                      name:
                                          nameTextEditingController.text.trim(),
                                      opDate: stock.opDate,
                                      opType: stock.opType,
                                      singleShareNetAmount:
                                          double.tryParse(
                                            stockPerShareCostTextEditingController
                                                .text
                                                .trim(),
                                          )!,
                                      stockId:
                                          stockIDTextEditingController.text
                                              .trim(),
                                      quantity:
                                          int.tryParse(
                                            stockTotalQntyTextEditingController
                                                .text
                                                .trim(),
                                          )!,
                                    );

                                    await Provider.of<Transactions>(
                                      context,
                                      listen: false,
                                    ).updateTransaction(stk).whenComplete(() {
                                      Future.delayed(
                                        Duration(milliseconds: 500),
                                      );
                                      if (context.mounted) {
                                        Navigator.popAndPushNamed(
                                          context,
                                          '/homepage',
                                        );
                                      }
                                    });
                                  }
                                },
                                child: Text('Update'),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: SizedBox(width: pageWidth * 0.02),
                            ),

                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Close'),
                              ),
                            ),
                          ],
                        ),
                      )
                      : Expanded(child: Container()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
