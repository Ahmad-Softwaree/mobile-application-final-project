import '../models/category.dart';
import '../models/expense.dart';
import '../models/profile.dart';

const List<Category> categories = [
  Category(id: 1, name: 'Food'),
  Category(id: 2, name: 'Transport'),
  Category(id: 3, name: 'Shopping'),
  Category(id: 4, name: 'Bills'),
  Category(id: 5, name: 'Health'),
  Category(id: 6, name: 'Fun'),
];

// Default user. Login with: ahmed / 1234
Profile createDefaultProfile() {
  return Profile(
    name: 'Ahmed Salah',
    email: 'ahmed@example.com',
    username: 'ahmad',
    phone: '0750 123 4567',
    password: '1234',
  );
}

List<Expense> createSampleExpenses() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  return [
    Expense(
      id: 1,
      title: 'Lunch',
      note: 'Chicken and rice',
      amount: 8.5,
      categoryId: 1,
      date: today,
    ),
    Expense(
      id: 2,
      title: 'Taxi',
      note: 'To university',
      amount: 3,
      categoryId: 2,
      date: today.subtract(const Duration(days: 1)),
    ),
    Expense(
      id: 3,
      title: 'Internet bill',
      note: 'Monthly package',
      amount: 25,
      categoryId: 4,
      date: today.subtract(const Duration(days: 3)),
    ),
    Expense(
      id: 4,
      title: 'New headphones',
      note: '',
      amount: 40,
      categoryId: 3,
      date: today.subtract(const Duration(days: 6)),
    ),
  ];
}
