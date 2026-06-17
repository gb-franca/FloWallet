import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => [..._transactions];

  TransactionProvider() {
    loadTransactions();
  }

  // Lógica de saldo total (Income - Expense)
  double get totalBalance {
    double total = 0.0;
    for (var t in _transactions) {
      total += (t.type == TransactionType.income ? t.value : -t.value);
    }
    return total;
  }

  // Soma apenas as entradas (Receitas)
  double get totalIncomes {
    return _transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.value);
  }

  // Soma apenas as saídas (Despesas)
  double get totalExpenses {
    return _transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.value);
  }

  // ADICIONAR TRANSAÇÃO
  Future<void> addTransaction(TransactionModel transaction) async {
    _transactions.insert(0, transaction);
    notifyListeners();
    await _saveToDisk();
  }

  // DELETAR TRANSAÇÃO
  Future<void> deleteTransaction(String id) async {
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
    await _saveToDisk();
  }

  // FUNÇÃO PRIVADA DE SALVAMENTO (Centraliza a lógica de persistência)
  Future<void> _saveToDisk() async {
    final prefs = await SharedPreferences.getInstance();

    // Aqui garantimos que o mapeamento use 'category' em vez de 'isBusiness'
    final String encodedData = json.encode(
      _transactions
          .map(
            (t) => {
              'id': t.id,
              'title': t.title,
              'value': t.value,
              'date': t.date.toIso8601String(),
              'category': t.category, // CAMPO ATUALIZADO
              'icon': t.icon.codePoint,
              'type': t.type.index,
            },
          )
          .toList(),
    );

    await prefs.setString('transactions_data', encodedData);
  }

  // CARREGAR DADOS DO DISCO
  Future<void> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('transactions_data');

    if (savedData != null) {
      try {
        final List<dynamic> decodedData = json.decode(savedData);

        _transactions = decodedData.map((item) {
          return TransactionModel(
            id: item['id'] ?? DateTime.now().toString(),
            title: item['title'] ?? 'Sem título',
            value: (item['value'] as num)
                .toDouble(), // Converte int ou double com segurança
            date: DateTime.parse(item['date']),
            category:
                item['category'] ??
                'Outros', // Fallback caso o dado antigo não tenha categoria
            icon: IconData(item['icon'], fontFamily: 'MaterialIcons'),
            type: TransactionType.values[item['type']],
          );
        }).toList();

        notifyListeners();
      } catch (e) {
        debugPrint("Erro ao carregar transações: $e");
        // Se houver erro de versão de dados, limpamos para evitar crash
        _transactions = [];
      }
    }
  }
}
