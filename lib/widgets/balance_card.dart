import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final double incomes;  // Adicionado
  final double expenses; // Adicionado

  const BalanceCard({
    super.key, 
    required this.balance,
    required this.incomes,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text("Saldo Total", style: TextStyle(color: Colors.white70)),
          Text(
            "R\$ ${balance.toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryItem("Receitas", incomes, AppTheme.income),
              _buildSummaryItem("Despesas", expenses, Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, double value, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(
          "R\$ ${value.toStringAsFixed(2)}",
          style: TextStyle(color: valueColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}