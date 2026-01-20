import 'package:flutter/material.dart';

enum TransactionType { payment, deposit, transfer, withdrawal }

class TransactionModel {
  final String id;
  final TransactionType type;
  final double amount;
  final String description;
  final String dateTime;
  final String category;
  final IconData icon;
  final String? status; // e.g., "Completed", "Pending"

  const TransactionModel({
    this.id = '', // Optional default for UI mocking
    required this.type,
    required this.amount,
    required this.description,
    required this.dateTime,
    required this.category,
    required this.icon,
    this.status = 'Completed',
  });

  // Helper to easily check if the amount should be positive (Green) or negative
  bool get isIncome => type == TransactionType.deposit;

  // Helper to get a formatted sign string
  String get sign => isIncome ? '+' : '-';
}
