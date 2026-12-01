import 'package:flutter/material.dart';
import 'package:w10_practice/data/expenses_data.dart';
import 'package:w10_practice/ui/expenses/expenses_form.dart';

import '../../models/expense.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          // Icon depending on the expense category
          leading: Icon(expense.category.icon),
          title: Text(expense.title),
          // Date formatted with the intl package
          subtitle: Text(expense.formattedDate),
          // Price in dollars
          trailing: Text(
            expense.formattedAmount,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ),
    );
  }
}

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = allExpenses;

  void onAddPressed() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      builder: (ctx) => ExpensesForm(onCreated: onExpenseCreated),
    );
  }

  void onExpenseCreated(Expense newExpense) {
    setState(() {
      _allExpenses.add(newExpense);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
        actions: [
          IconButton(
            onPressed: onAddPressed,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: _allExpenses.length,
          itemBuilder: (context, i) => ExpenseCard(expense: _allExpenses[i]),
        ),
      ),
    );
  }
}