/// One expense entry.
class Expense {
  final int id;
  final String title;
  final String note;
  final double amount;
  final int categoryId;
  final DateTime date;

  const Expense({
    required this.id,
    required this.title,
    required this.note,
    required this.amount,
    required this.categoryId,
    required this.date,
  });
}
