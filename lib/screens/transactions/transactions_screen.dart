import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Certifique-se de ter o intl no pubspec.yaml
import '../../provider/transaction_provider.dart';
import '../../widgets/transaction_item.dart';
import '../../core/app_theme.dart';
import '../../models/transaction_model.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _searchQuery = "";

  // Função auxiliar para formatar a data do cabeçalho
  String _formatHeaderDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(date.year, date.month, date.day);

    if (dateToCheck == today) return "Hoje";
    if (dateToCheck == yesterday) return "Ontem";
    return DateFormat('dd/MM/yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final transProvider = context.watch<TransactionProvider>();

    // 1. Filtrar a lista pela busca
    final filteredList = transProvider.transactions.where((t) {
      return t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    // 2. AGRUPAR por data (YMD para garantir que horas diferentes não criem grupos novos)
    Map<String, List<TransactionModel>> groupedTransactions = {};
    for (var t in filteredList) {
      String dateKey = DateFormat('yyyy-MM-dd').format(t.date);
      if (groupedTransactions[dateKey] == null)
        groupedTransactions[dateKey] = [];
      groupedTransactions[dateKey]!.add(t);
    }

    final sortedKeys = groupedTransactions.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return Scaffold(
      appBar: AppBar(title: const Text("Extrato"), centerTitle: true),
      body: Column(
        children: [
          // Barra de busca
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: "Procurar no histórico...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Lista Agrupada
          Expanded(
            child: sortedKeys.isEmpty
                ? const Center(child: Text("Nenhuma transação encontrada."))
                : ListView.builder(
                    itemCount: sortedKeys.length,
                    itemBuilder: (context, index) {
                      String dateKey = sortedKeys[index];
                      List<TransactionModel> items =
                          groupedTransactions[dateKey]!;
                      DateTime date = DateTime.parse(dateKey);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Cabeçalho da Data
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                            child: Text(
                              _formatHeaderDate(date),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          // Itens daquele dia
                          ...items
                              .map((t) => TransactionItem(transaction: t))
                              .toList(),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
