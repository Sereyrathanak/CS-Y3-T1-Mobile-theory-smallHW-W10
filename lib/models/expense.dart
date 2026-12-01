import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

final dateFormatter = DateFormat.yMd();

enum Category {
  food(icon: Icons.food_bank),
  travel(icon: Icons.flight_takeoff),
  leisure(icon: Icons.piano),
  work(icon: Icons.laptop);

  final IconData icon;

  const Category({required this.icon});
}

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  String get formattedDate => dateFormatter.format(date);
  String get formattedAmount => '${amount.toStringAsFixed(2)} \$';
}