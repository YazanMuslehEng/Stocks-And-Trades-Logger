import 'package:flutter/material.dart';

class DashboardItem extends StatefulWidget {
  final String text;


  const DashboardItem({
    super.key,
    required this.text,

  });

  @override
  State<DashboardItem> createState() => _DashboardItemState();
}

class _DashboardItemState extends State<DashboardItem> {
  @override
  Widget build(BuildContext context) {
    return Text(widget.text);
  }
}
