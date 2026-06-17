import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class TransactionModel {
  final String id;
  final String title;
  final double value;
  final DateTime date;
  final String category; // Agora a categoria é o ponto central
  final IconData icon;
  final TransactionType type;

  TransactionModel({
    required this.id,
    required this.title,
    required this.value,
    required this.date,
    required this.category,
    required this.icon,
    required this.type,
  });

  // Ajustando o toMap para o SharedPreferences
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'value': value,
      'date': date.toIso8601String(),
      'category': category,
      'icon': icon.codePoint,
      'type': type.index,
    };
  }
}