import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/transaction_item.dart';
import '../../models/transaction_model.dart';
import '../../provider/transaction_provider.dart';
import '../../core/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Agora o filtro é baseado no nome da Categoria
  String selectedFilter = "Todos";

  @override
  Widget build(BuildContext context) {
    final transProvider = context.watch<TransactionProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Lógica de filtragem baseada na String da Categoria
    List<TransactionModel> filteredTransactions = transProvider.transactions;
    if (selectedFilter != "Todos") {
      filteredTransactions = transProvider.transactions
          .where((t) => t.category == selectedFilter)
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("FlowWallet"),
        actions: [
          IconButton(
            onPressed: () {
              // Navegar para Perfil (Aba 4) futuramente
            },
            icon: const Icon(Icons.account_circle_outlined, size: 30),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceCard(
              balance: transProvider.totalBalance,
              incomes: transProvider.totalIncomes,
              expenses: transProvider.totalExpenses,
            ),
            const SizedBox(height: 30),

            const Text(
              "Últimas Transações",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // BARRA DE FILTROS DINÂMICA
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _filterChip("Todos"),
                  const SizedBox(width: 8),
                  _filterChip("Trabalho/Serviços"), // Ajustado
                  const SizedBox(width: 8),
                  _filterChip("Compras/Produtos"), // Ajustado
                  const SizedBox(width: 8),
                  _filterChip("Alimentação"),
                  const SizedBox(width: 8),
                  _filterChip("Moradia/Contas"), // Ajustado
                  const SizedBox(width: 8),
                  _filterChip("Saúde"),
                  const SizedBox(width: 8),
                  _filterChip("Transporte"),
                  const SizedBox(width: 8),
                  _filterChip("Educação"),
                  const SizedBox(width: 8),
                  _filterChip("Lazer/Estilo de Vida"), // Ajustado
                  const SizedBox(width: 8),
                  _filterChip("Outros"),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // LISTA DINÂMICA
            if (filteredTransactions.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: Center(
                  child: Text("Nenhuma transação nesta categoria."),
                ),
              )
            else
              ...filteredTransactions
                  .take(5)
                  .map((t) => TransactionItem(transaction: t))
                  .toList(),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label) {
    bool isSelected = selectedFilter == label;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          selectedFilter = label;
        });
      },
      selectedColor: AppTheme.primary,
      // Garante que o texto fique visível no Dark Mode
      labelStyle: TextStyle(
        color: isSelected
            ? Colors.white
            : (isDark ? Colors.white70 : Colors.black87),
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}
