import 'package:flutter/material.dart';
import 'data/sample_data.dart';
import 'models/expense.dart';
import 'models/profile.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'theme.dart';

void main() {
  runApp(const LegendExpenseApp());
}

class LegendExpenseApp extends StatelessWidget {
  const LegendExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LegendExpense',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
              color: AppColors.text,
              fontSize: 20,
              fontWeight: FontWeight.w800),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.purple,
            foregroundColor: Colors.white,
            textStyle:
                const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.purple,
            side: const BorderSide(color: AppColors.purple, width: 2),
            minimumSize: const Size(0, 48),
            textStyle:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
      home: const AppRoot(),
    );
  }
}

/// Which screen is shown.
enum AppScreen { login, home, profile }

/// Parent widget that owns the app data (lifting state up).
/// Screens get data and report events through callbacks.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  AppScreen _screen = AppScreen.login;
  Profile _profile = createDefaultProfile();
  final List<Expense> _expenses = createSampleExpenses();
  int _nextId = 100;

  bool _login(String username, String password) {
    if (username == _profile.username && password == _profile.password) {
      setState(() => _screen = AppScreen.home);
      return true;
    }
    return false;
  }

  void _addExpense(Expense e) {
    setState(() {
      _expenses.add(Expense(
        id: _nextId++,
        title: e.title,
        note: e.note,
        amount: e.amount,
        categoryId: e.categoryId,
        date: e.date,
      ));
    });
  }

  void _updateExpense(Expense e) {
    setState(() {
      final index = _expenses.indexWhere((x) => x.id == e.id);
      if (index != -1) _expenses[index] = e;
    });
  }

  void _deleteExpense(int id) {
    setState(() => _expenses.removeWhere((x) => x.id == id));
  }

  @override
  Widget build(BuildContext context) {
    switch (_screen) {
      case AppScreen.login:
        return LoginScreen(onLogin: _login);
      case AppScreen.profile:
        return ProfileScreen(
          profile: _profile,
          onSave: (p) => setState(() => _profile = p),
          onBack: () => setState(() => _screen = AppScreen.home),
        );
      case AppScreen.home:
        return HomeScreen(
          expenses: _expenses,
          onAdd: _addExpense,
          onUpdate: _updateExpense,
          onDelete: _deleteExpense,
          onOpenProfile: () => setState(() => _screen = AppScreen.profile),
          onLogout: () => setState(() => _screen = AppScreen.login),
        );
    }
  }
}
