import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/transaction_model.dart';
import '../provider/transaction_provider.dart';

class AddTransactionModal extends StatefulWidget {
  const AddTransactionModal({super.key});

  @override
  State<AddTransactionModal> createState() => _AddTransactionModalState();
}

class _AddTransactionModalState extends State<AddTransactionModal> {
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  
  bool isIncome = false; 
  String _selectedCategory = 'Trabalho/Serviços';

  // Lista de categorias com seus respectivos ícones
 final List<Map<String, dynamic>> _categories = [
  {'name': 'Trabalho/Serviços', 'icon': Icons.work_outline},
  {'name': 'Compras/Produtos', 'icon': Icons.shopping_bag_outlined},
  {'name': 'Alimentação', 'icon': Icons.restaurant},
  {'name': 'Moradia/Contas', 'icon': Icons.home_work_outlined},
  {'name': 'Saúde', 'icon': Icons.medical_services_outlined},
  {'name': 'Transporte', 'icon': Icons.directions_car_filled_outlined},
  {'name': 'Educação', 'icon': Icons.school_outlined},
  {'name': 'Lazer/Estilo de Vida', 'icon': Icons.local_activity_outlined},
  {'name': 'Outros', 'icon': Icons.more_horiz_outlined},
];

  @override
  void dispose() {
    _valueController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Nova Transação", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
            ],
          ),
          const SizedBox(height: 20),

          // Valor
          TextField(
            controller: _valueController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              prefixText: "R\$ ",
              hintText: "0,00",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
          const SizedBox(height: 15),

          // Descrição/Título
          TextField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: "O que você comprou/vendeu?",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 15),

          // Seletor de Tipo
          Row(
            children: [
              _typeButton("Despesa", AppTheme.expense, !isIncome, () => setState(() => isIncome = false)),
              const SizedBox(width: 10),
              _typeButton("Receita", AppTheme.income, isIncome, () => setState(() => isIncome = true)),
            ],
          ),
          const SizedBox(height: 20),

          // Seletor de Categoria (Dropdown)
          const Text("Categoria", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                items: _categories.map((cat) {
                  return DropdownMenuItem<String>(
                    value: cat['name'],
                    child: Row(
                      children: [
                        Icon(cat['icon'], size: 20, color: AppTheme.primary),
                        const SizedBox(width: 10),
                        Text(cat['name']),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Botão Confirmar
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                final double? enteredValue = double.tryParse(_valueController.text.replaceAll(',', '.'));
                
                if (enteredValue == null || enteredValue <= 0 || _titleController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Preencha o valor e a descrição!")),
                  );
                  return;
                }

                // Encontra o ícone correspondente à categoria selecionada
                final selectedIcon = _categories.firstWhere((c) => c['name'] == _selectedCategory)['icon'];

                final newTransaction = TransactionModel(
                  id: DateTime.now().toString(),
                  title: _titleController.text,
                  value: enteredValue,
                  date: DateTime.now(),
                  category: _selectedCategory,
                  icon: selectedIcon,
                  type: isIncome ? TransactionType.income : TransactionType.expense,
                );

                Provider.of<TransactionProvider>(context, listen: false).addTransaction(newTransaction);
                Navigator.pop(context); 
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Confirmar Transação", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _typeButton(String label, Color color, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color),
          ),
          child: Text(
            label,
            style: TextStyle(color: isSelected ? Colors.white : color, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}