import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Models/transactions.dart';
import 'package:provider/provider.dart';

class StockDeleteAlertDialog extends StatefulWidget {
  final Stock stock;

  const StockDeleteAlertDialog({
    super.key,

    required this.stock,
 
  });

  @override
  State<StockDeleteAlertDialog> createState() => _StockDeleteAlertDialogState();
}

class _StockDeleteAlertDialogState extends State<StockDeleteAlertDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Text('Are you sure you want to delete this item?'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () async {
            await Provider.of<Transactions>(context, listen: false)
                .deleteTransaction(widget.stock.id)
                .whenComplete(() {
                  setState(() {
                    Navigator.of(context).pop();
                   
                  });
                });
          },
          child: Text('Yes!'),
        ),
      ],
    );
  }
}
