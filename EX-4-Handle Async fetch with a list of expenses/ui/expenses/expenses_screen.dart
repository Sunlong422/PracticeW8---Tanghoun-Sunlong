import 'package:flutter/material.dart';
import '../../data/expenses_data.dart';
import '../../models/expense.dart';
import 'expenses_form.dart';
import 'expenses_tile.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  List<Expense>? expense;

  @override
  void initState() {
    super.initState();
    fetchExpense().then((data) {
      setState(() {
        expense = data;
      });
    });
  }

  void onAddPressed(BuildContext context) async {
    Expense? newExpense = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ExpenseForm()),
    );

    if (newExpense != null) {
      setState(() {
        allExpenses!.add(
          newExpense,
        ); // add the new expense to the list and refresh UI
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (expense == null) {
      content = const Center(child: CircularProgressIndicator());
    } else {
      content = ListView.builder(
        itemCount: allExpenses!.length,
        itemBuilder: (context, i) => ExpenseTile(expense: allExpenses![i]),
      );
    }

    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => onAddPressed(context),
            icon: Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
      ),
      body: Padding(padding: const EdgeInsets.all(20.0), child: content),
    );
  }
}
