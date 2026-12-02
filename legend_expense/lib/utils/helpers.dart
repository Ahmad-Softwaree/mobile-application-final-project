import '../data/sample_data.dart';

/// 2026-12-05 -> 05/12/2026
String formatDate(DateTime d) {
  final day = d.day.toString().padLeft(2, '0');
  final month = d.month.toString().padLeft(2, '0');
  return '$day/$month/${d.year}';
}

String formatMoney(double amount) {
  return '\$${amount.toStringAsFixed(2)}';
}

/// Finds the category name from its id.
String categoryName(int id) {
  for (final c in categories) {
    if (c.id == id) return c.name;
  }
  return 'Other';
}
