import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../provider/transaction_provider.dart';
import '../../models/transaction_model.dart';
import '../../core/app_theme.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  DateTime _selectedMonth = DateTime.now();

  // Função para mudar o mês
  void _changeMonth(int increment) {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + increment);
    });
  }

  @override
  Widget build(BuildContext context) {
    final transProvider = context.watch<TransactionProvider>();
    
    // 1. Filtrar transações apenas do mês/ano selecionado
    final monthlyExpenses = transProvider.transactions.where((t) {
      return t.type == TransactionType.expense &&
             t.date.month == _selectedMonth.month &&
             t.date.year == _selectedMonth.year;
    }).toList();

    // 2. Agrupar valores por categoria
    Map<String, double> dataMap = {};
    for (var t in monthlyExpenses) {
      dataMap.update(t.category, (value) => value + t.value, ifAbsent: () => t.value);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Análise Mensal"), centerTitle: true),
      body: Column(
        children: [
          // SELETOR DE MÊS ESTILIZADO
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            color: AppTheme.primary.withOpacity(0.05),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: () => _changeMonth(-1), icon: const Icon(Icons.chevron_left)),
                Text(
                  DateFormat('MMMM yyyy', 'pt_BR').format(_selectedMonth).toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
                IconButton(onPressed: () => _changeMonth(1), icon: const Icon(Icons.chevron_right)),
              ],
            ),
          ),

          Expanded(
            child: monthlyExpenses.isEmpty
                ? _buildEmptyState()
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // GRÁFICO MAIS ESTILIZADO (Donut Chart)
                        SizedBox(
                          height: 220,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              PieChart(
                                PieChartData(
                                  sectionsSpace: 4,
                                  centerSpaceRadius: 60,
                                  sections: _getSections(dataMap),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text("Total Gasto", style: TextStyle(color: Colors.grey, fontSize: 12)),
                                  Text(
                                    "R\$ ${dataMap.values.fold(0.0, (a, b) => a + b).toStringAsFixed(2)}",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // LISTA DE CATEGORIAS COM PROGRESSO
                        ...dataMap.entries.map((entry) => _buildCategoryTile(entry, dataMap.values.fold(0.0, (a, b) => a + b))).toList(),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.pie_chart_outline, size: 80, color: Colors.grey.withOpacity(0.4)),
          const SizedBox(height: 10),
          const Text("Sem gastos registrados neste mês.", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildCategoryTile(MapEntry<String, double> entry, double total) {
    double percentage = (entry.value / total) * 100;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text("${percentage.toStringAsFixed(1)}%"),
            ],
          ),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: entry.value / total,
            backgroundColor: Colors.grey[200],
            color: _getColorForCategory(entry.key),
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _getSections(Map<String, double> dataMap) {
    return dataMap.entries.map((entry) {
      return PieChartSectionData(
        color: _getColorForCategory(entry.key),
        value: entry.value,
        title: '',
        radius: 18, // Donut mais fino e elegante
      );
    }).toList();
  }

  Color _getColorForCategory(String category) {
    final colors = {
      'Trabalho/Serviços': Colors.indigo,
      'Compras/Produtos': Colors.orangeAccent,
      'Alimentação': AppTheme.income,
      'Moradia/Contas': Colors.deepPurpleAccent,
      'Transporte': Colors.cyan,
      'Saúde': Colors.redAccent,
      'Educação': Colors.amber,
      'Lazer/Estilo de Vida': Colors.pinkAccent,
    };
    return colors[category] ?? AppTheme.primary;
  }
}