import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction_model.dart';
import '../core/app_theme.dart';
import '../provider/transaction_provider.dart'; // Mantenha conforme sua pasta

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    // Detecta se o tema atual é dark para ajustar as cores do card internamente
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dismissible(
      key: ValueKey(transaction.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.expense,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        Provider.of<TransactionProvider>(context, listen: false)
            .deleteTransaction(transaction.id);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${transaction.title} removida!"),
            backgroundColor: AppTheme.primary,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          // Se for dark, usa a cor do card definida no tema, se não, branco
          color: isDark ? Theme.of(context).cardTheme.color : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (!isDark) // Sombra apenas no modo claro para não "sujar" o dark
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              // No dark mode o fundo do ícone fica levemente mais claro que o card
              color: isDark ? Colors.white.withOpacity(0.05) : AppTheme.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              transaction.icon, 
              color: transaction.type == TransactionType.income 
                  ? AppTheme.income 
                  : AppTheme.primary,
            ),
          ),
          title: Text(
            transaction.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            transaction.category, // MOSTRANDO A CATEGORIA AQUI
            style: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.grey[600], 
              fontSize: 12,
            ),
          ),
          trailing: Text(
            "${transaction.type == TransactionType.income ? '+' : '-'} R\$ ${transaction.value.toStringAsFixed(2)}",
            style: TextStyle(
              color: transaction.type == TransactionType.income
                  ? AppTheme.income
                  : AppTheme.expense,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}