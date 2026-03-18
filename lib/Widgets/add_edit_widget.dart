import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:logger_stck/Models/stock.dart';
import 'package:logger_stck/Pages/add_edit_trades_page.dart';

class AddEditWidget extends StatefulWidget {
  final Stock stock;
  const AddEditWidget({super.key,  required  this.stock});

  @override
  State<AddEditWidget> createState() => _AddEditWidgetState();
}

class _AddEditWidgetState extends State<AddEditWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 8.0,
              sigmaY: 8.0,
            ), // Adjust blur intensity here
            child: Container(),
          ),
        ),
        AddOrEditTransactions(
          stock: widget.stock,
          isEditingStock: true,
        ),
      ],
    );
  }
}
