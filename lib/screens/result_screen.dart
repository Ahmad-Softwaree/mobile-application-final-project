import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  final String categoryName;
  final int score;
  final int total;
  final List<String> wrong;
  final VoidCallback onPlayAgain;
  final VoidCallback onHome;

  const ResultScreen({
    super.key,
    required this.categoryName,
    required this.score,
    required this.total,
    required this.wrong,
    required this.onPlayAgain,
    required this.onHome,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _showWrong = false;

  String get _message {
    final ratio = widget.score / widget.total;
    if (ratio == 1) return 'Perfect! You are a genius 🎉';
    if (ratio >= 0.6) return 'Great job! Keep it up 👏';
    return 'Good try! Practice makes perfect 💪';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.categoryName} Results')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                width: 170,
                height: 170,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF7C4DFF), Color(0xFFFF6EC7)],
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${widget.score}/${widget.total}',
                        style: const TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.w900,
                            color: Colors.white)),
                    const Text('correct',
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(_message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: widget.onPlayAgain,
                  child: const Text('Play Again'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  onPressed: widget.onHome,
                  child: const Text('Change Category'),
                ),
              ),
              // Only offer the review when there are mistakes.
              if (widget.wrong.isNotEmpty) ...[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => setState(() => _showWrong = !_showWrong),
                  child: Text(_showWrong
                      ? 'Hide missed questions'
                      : 'Review missed questions (${widget.wrong.length})'),
                ),
                if (_showWrong)
                  ...widget.wrong.map(
                    (q) => Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDE8E8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text('❌  $q'),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
