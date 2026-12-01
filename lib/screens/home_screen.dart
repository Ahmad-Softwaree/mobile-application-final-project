import 'package:flutter/material.dart';
import '../data/categories.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatefulWidget {
  final int selectedIndex;
  final int bestScore;
  final void Function(int index) onSelectCategory; // child -> parent
  final VoidCallback onStart;

  const HomeScreen({
    super.key,
    required this.selectedIndex,
    required this.bestScore,
    required this.onSelectCategory,
    required this.onStart,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showRules = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Master')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset('assets/images/logo.png',
                    width: 110, height: 110),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Test your knowledge!',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(height: 6),
              const Center(
                child: Text(
                  'Pick a category and answer 6 questions.',
                  style: TextStyle(fontSize: 14, color: Color(0xFF7B7799)),
                ),
              ),
              const SizedBox(height: 16),
              // Conditional rendering: only show when a best score exists.
              if (widget.bestScore > 0)
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF4D6),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      '🏆 Best score: ${widget.bestScore}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              const Text('Choose a category',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              // map() generates one card per category.
              ...categories.asMap().entries.map(
                    (entry) => CategoryCard(
                      category: entry.value,
                      selected: entry.key == widget.selectedIndex,
                      onTap: () => widget.onSelectCategory(entry.key),
                    ),
                  ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: widget.onStart,
                  child: const Text('Start Quiz'),
                ),
              ),
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () => setState(() => _showRules = !_showRules),
                  child: Text(_showRules ? 'Hide rules' : 'How to play?'),
                ),
              ),
              if (_showRules)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEAFF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    '1. Choose a category.\n'
                    '2. Tap the answer you think is right.\n'
                    '3. Each correct answer gives 1 point.\n'
                    '4. Questions and options are shuffled every time!',
                    style: TextStyle(height: 1.6),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
