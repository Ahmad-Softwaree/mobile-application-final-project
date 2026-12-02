import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/expense.dart';
import '../theme.dart';
import '../utils/helpers.dart';
import 'app_text_field.dart';

/// Opens the add / update expense modal.
/// The dark, semi-transparent background is the barrierColor.
/// Returns the new Expense, or null when cancelled.
Future<Expense?> showExpenseForm(BuildContext context, {Expense? expense}) {
  return showDialog<Expense>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    builder: (context) => ExpenseFormDialog(expense: expense),
  );
}

class ExpenseFormDialog extends StatefulWidget {
  final Expense? expense; // null = add mode, not null = update mode

  const ExpenseFormDialog({super.key, this.expense});

  @override
  State<ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends State<ExpenseFormDialog> {
  late TextEditingController _title;
  late TextEditingController _amount;
  late TextEditingController _note;
  late int _categoryId;
  late DateTime _date;
  String _error = '';

  bool get _isEdit => widget.expense != null;

  @override
  void initState() {
    super.initState();
    final e = widget.expense;
    _title = TextEditingController(text: e?.title ?? '');
    _amount = TextEditingController(text: e == null ? '' : '${e.amount}');
    _note = TextEditingController(text: e?.note ?? '');
    _categoryId = e?.categoryId ?? categories.first.id;
    _date = e?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    final amount = double.tryParse(_amount.text.trim());
    if (_title.text.trim().isEmpty) {
      setState(() => _error = 'Please enter a title.');
      return;
    }
    if (amount == null || amount <= 0) {
      setState(() => _error = 'Please enter a valid amount.');
      return;
    }
    Navigator.pop(
      context,
      Expense(
        id: widget.expense?.id ?? 0, // the parent gives new expenses an id
        title: _title.text.trim(),
        note: _note.text.trim(),
        amount: amount,
        categoryId: _categoryId,
        date: DateTime(_date.year, _date.month, _date.day),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isEdit ? 'Update Expense' : 'Add Expense',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            AppTextField(label: 'Title', controller: _title),
            AppTextField(
              label: 'Amount (\$)',
              controller: _amount,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
            ),
            const Text('Category',
                style: TextStyle(
                    fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: categories
                  .map((c) => ChoiceChip(
                        label: Text(c.name),
                        selected: c.id == _categoryId,
                        onSelected: (_) => setState(() => _categoryId = c.id),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 14),
            const Text('Date',
                style: TextStyle(
                    fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _pickDate,
                child: Text(formatDate(_date)),
              ),
            ),
            const SizedBox(height: 14),
            AppTextField(label: 'Note (optional)', controller: _note),
            if (_error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(_error,
                    style: const TextStyle(
                        color: AppColors.red, fontWeight: FontWeight.w600)),
              ),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _save,
                    child: Text(_isEdit ? 'Update' : 'Add'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
