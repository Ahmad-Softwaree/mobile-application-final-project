import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../theme.dart';
import '../widgets/expense_card.dart';
import '../widgets/expense_form_dialog.dart';
import '../widgets/filter_bar.dart';
import '../widgets/summary_card.dart';

class HomeScreen extends StatefulWidget {
  final List<Expense> expenses;
  final void Function(Expense expense) onAdd;
  final void Function(Expense expense) onUpdate;
  final void Function(int id) onDelete;
  final VoidCallback onOpenProfile;
  final VoidCallback onLogout;

  const HomeScreen({
    super.key,
    required this.expenses,
    required this.onAdd,
    required this.onUpdate,
    required this.onDelete,
    required this.onOpenProfile,
    required this.onLogout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Filter values live here and are passed down to FilterBar.
  int? _categoryId;
  DateTime? _from;
  DateTime? _to;

  List<Expense> get _filtered {
    final list = widget.expenses.where((e) {
      if (_categoryId != null && e.categoryId != _categoryId) return false;
      if (_from != null && e.date.isBefore(_from!)) return false;
      if (_to != null && e.date.isAfter(_to!)) return false;
      return true;
    }).toList();
    list.sort((a, b) => b.date.compareTo(a.date)); // newest first
    return list;
  }

  Future<void> _addExpense() async {
    final result = await showExpenseForm(context);
    if (result != null) widget.onAdd(result);
  }

  Future<void> _editExpense(Expense expense) async {
    final result = await showExpenseForm(context, expense: expense);
    if (result != null) widget.onUpdate(result);
  }

  Future<void> _confirmDelete(Expense expense) async {
    final yes = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      builder: (context) => AlertDialog(
        title: const Text('Delete expense?'),
        content: Text('"${expense.title}" will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete',
                style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
    if (yes == true) widget.onDelete(expense.id);
  }

  @override
  Widget build(BuildContext context) {
    final shown = _filtered;
    final total = shown.fold<double>(0, (sum, e) => sum + e.amount);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onOpenProfile,
          icon: const Icon(Icons.account_circle,
              size: 32, color: AppColors.purple),
        ),
        title: const Text('LegendExpense'),
        actions: [
          IconButton(
            onPressed: _addExpense,
            icon: const Icon(Icons.add_circle,
                size: 30, color: AppColors.purple),
          ),
          IconButton(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout, color: AppColors.grey),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SummaryCard(total: total, count: shown.length),
          const SizedBox(height: 20),
          const Text('Filters',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          FilterBar(
            categoryId: _categoryId,
            from: _from,
            to: _to,
            onCategoryChanged: (id) => setState(() => _categoryId = id),
            onFromChanged: (d) => setState(() => _from = d),
            onToChanged: (d) => setState(() => _to = d),
            onClear: () => setState(() {
              _categoryId = null;
              _from = null;
              _to = null;
            }),
          ),
          const SizedBox(height: 14),
          const Text('Expenses',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          // Conditional rendering: empty message or the list of cards.
          if (shown.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40),
              alignment: Alignment.center,
              child: const Text(
                'No expenses found.\nTap + to add one.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey, height: 1.5),
              ),
            )
          else
            // map() builds one card per expense.
            ...shown.map(
              (e) => ExpenseCard(
                expense: e,
                onEdit: () => _editExpense(e),
                onDelete: () => _confirmDelete(e),
              ),
            ),
        ],
      ),
    );
  }
}
