import 'package:flutter/material.dart';
import 'data/expenses_data.dart';
import 'ui/expenses/expenses_screen.dart';

void main() {
  fetchExpense().then((expenses) {
    for (final e in expenses) {
      print('${e.title} \$${e.amount}');
    }
  });
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpensesScreen(),
    ),
  );
}
