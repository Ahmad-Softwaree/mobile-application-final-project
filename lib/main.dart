import 'package:flutter/material.dart';
import 'data/categories.dart';
import 'models/question.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF6C4DF6);
    return MaterialApp(
      title: 'Quiz Master',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        scaffoldBackgroundColor: const Color(0xFFF6F4FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF6F4FF),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
              color: Color(0xFF2D2A4A),
              fontSize: 20,
              fontWeight: FontWeight.w800),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            textStyle:
                const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: purple,
            side: const BorderSide(color: purple, width: 2),
            textStyle:
                const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
      home: const QuizRoot(),
    );
  }
}

/// Which screen is currently shown.
enum AppScreen { home, quiz, result }

/// Parent widget that owns the app state ("lifting state up").
/// Children receive data and report events through callbacks.
class QuizRoot extends StatefulWidget {
  const QuizRoot({super.key});

  @override
  State<QuizRoot> createState() => _QuizRootState();
}

class _QuizRootState extends State<QuizRoot> {
  AppScreen _screen = AppScreen.home;
  int _categoryIndex = 0;
  int _bestScore = 0;
  int _lastScore = 0;
  List<String> _lastWrong = [];
  List<Question> _questions = [];

  Category get _category => categories[_categoryIndex];

  void _startQuiz() {
    setState(() {
      _questions = [..._category.questions]..shuffle();
      _screen = AppScreen.quiz;
    });
  }

  void _finishQuiz(int score, List<String> wrong) {
    setState(() {
      _lastScore = score;
      _lastWrong = wrong;
      if (score > _bestScore) _bestScore = score;
      _screen = AppScreen.result;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Conditional rendering of the current screen.
    switch (_screen) {
      case AppScreen.quiz:
        return QuizScreen(
          // Key forces a fresh state for every new game.
          key: UniqueKey(),
          category: _category,
          questions: _questions,
          onFinished: _finishQuiz,
          onQuit: () => setState(() => _screen = AppScreen.home),
        );
      case AppScreen.result:
        return ResultScreen(
          categoryName: _category.name,
          score: _lastScore,
          total: _questions.length,
          wrong: _lastWrong,
          onPlayAgain: _startQuiz,
          onHome: () => setState(() => _screen = AppScreen.home),
        );
      case AppScreen.home:
        return HomeScreen(
          selectedIndex: _categoryIndex,
          bestScore: _bestScore,
          onSelectCategory: (i) => setState(() => _categoryIndex = i),
          onStart: _startQuiz,
        );
    }
  }
}
