import 'package:flutter/material.dart';
import 'data/categories.dart';
import 'data/questions.dart';
import 'models/category.dart';
import 'models/question.dart';
import 'screens/home_screen.dart';
import 'screens/play_screen.dart';
import 'screens/result_screen.dart';
import 'theme.dart';

void main() {
  runApp(const WouldYouRatherApp());
}

class WouldYouRatherApp extends StatelessWidget {
  const WouldYouRatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Would You Rather',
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
            textStyle:
                const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
      home: const AppRoot(),
    );
  }
}

/// Which screen is shown.
enum AppScreen { home, play, result }

/// Parent widget that owns the game state (lifting state up).
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  AppScreen _screen = AppScreen.home;
  Category _category = categories.first;
  List<Question> _questions = [];
  List<Answer> _picks = [];

  void _startGame(Category category) {
    setState(() {
      _category = category;
      _questions = [...questionsOf(category.id)]..shuffle();
      _screen = AppScreen.play;
    });
  }

  void _finishGame(List<Answer> picks) {
    setState(() {
      _picks = picks;
      _screen = AppScreen.result;
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_screen) {
      case AppScreen.home:
        return HomeScreen(onSelectCategory: _startGame);
      case AppScreen.play:
        return PlayScreen(
          key: UniqueKey(), // fresh state for every new game
          category: _category,
          questions: _questions,
          onFinished: _finishGame,
          onQuit: () => setState(() => _screen = AppScreen.home),
        );
      case AppScreen.result:
        return ResultScreen(
          categoryName: _category.name,
          questions: _questions,
          picks: _picks,
          onPlayAgain: () => _startGame(_category),
          onHome: () => setState(() => _screen = AppScreen.home),
        );
    }
  }
}
