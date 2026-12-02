import 'package:flutter/material.dart';
import '../models/question.dart';
import '../widgets/result_tile.dart';

class ResultScreen extends StatelessWidget {
  final String categoryName;
  final List<Question> questions;
  final List<Answer> picks; // picks[i] is the answer for questions[i]
  final VoidCallback onPlayAgain;
  final VoidCallback onHome;

  const ResultScreen({
    super.key,
    required this.categoryName,
    required this.questions,
    required this.picks,
    required this.onPlayAgain,
    required this.onHome,
  });

  /// Average % of people who chose the same answers as the user.
  int get _average {
    int sum = 0;
    for (final a in picks) {
      sum += a.percentage;
    }
    return (sum / picks.length).round();
  }

  int get _withCrowdCount => picks.where((a) => a.percentage >= 50).length;

  String get _message {
    if (_average >= 60) return 'You think like most people! 🤝';
    if (_average >= 45) return 'Perfectly balanced! ⚖️';
    return 'You are one of a kind! 🦄';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$categoryName Results')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Container(
              width: 170,
              height: 170,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFFFF5C7A), Color(0xFF3D7BFF)],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$_average%',
                      style: const TextStyle(
                          fontSize: 46,
                          fontWeight: FontWeight.w900,
                          color: Colors.white)),
                  const Text('agree with you',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(_message,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(
            'You sided with the crowd in $_withCrowdCount of ${picks.length} questions.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF7B7799)),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: onPlayAgain,
              child: const Text('Play Again'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 54,
            child: OutlinedButton(
              onPressed: onHome,
              child: const Text('Choose Another Category'),
            ),
          ),
          const SizedBox(height: 22),
          const Text('Your answers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          // map() with index: one tile per question.
          ...questions.asMap().entries.map(
                (e) => ResultTile(
                  number: e.key + 1,
                  question: e.value,
                  picked: picks[e.key],
                ),
              ),
        ],
      ),
    );
  }
}
