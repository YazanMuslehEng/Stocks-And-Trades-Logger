import 'package:flutter/material.dart';

class MonthlyReport extends StatefulWidget {
  const MonthlyReport({super.key});

  @override
  State<MonthlyReport> createState() => _MonthlyReportState();
}

class _MonthlyReportState extends State<MonthlyReport> {
  Map<String, double> monthlyP = {
    'Jan': 0,
    'Feb': 0,
    'Mar': 0,
    'Apr': 0,
    'May': 0,
    'Jun': 0,
    'Jul': 0,
    'Aug': 0,
    'Sep': 0,
    'Oct': 0,
    'Nov': 0,
    'Dec': 0,
  };

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: [
        DataColumn(label: Text('Month')),
        DataColumn(label: Text('Net P/L')),
      ],
      rows: List<DataRow>.generate(
        12,
        (i) => DataRow(
          cells: [
            DataCell(Text(monthlyP.keys.elementAt(i))),
            DataCell(Text(monthlyP.values.elementAt(i).toStringAsFixed(2))),
          ],
        ),
      ),
    );
  }
}
