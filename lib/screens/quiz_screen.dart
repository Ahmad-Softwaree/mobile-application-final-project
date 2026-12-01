import 'package:flutter/material.dart';
import '../models/question.dart';
import '../widgets/option_button.dart';

class QuizScreen extends StatefulWidget {
  final Category category;
  final List<Question> questions; // already shuffled by the parent
  final void Function(int score, List<String> wrong) onFinished;
  final VoidCallback onQuit;

  const QuizScreen({
    super.key,
    required this.category,
    required this.questions,
    required this.onFinished,
    required this.onQuit,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  String? _selected; // null = not answered yet
  final List<String> _wrong = [];
  late List<String> _options;

  @override
  void initState() {
    super.initState();
    _loadOptions();
  }

  void _loadOptions() {
    // Spread copies the list so shuffle() doesn't change the original.
    _options = [...widget.questions[_index].options]..shuffle();
  }

  void _choose(String option) {
    final q = widget.questions[_index];
    setState(() {
      _selected = option;
      if (q.isCorrect(option)) {
        _score++;
      } else {
        _wrong.add(q.text);
      }
    });
  }

  void _next() {
    if (_index == widget.questions.length - 1) {
      widget.onFinished(_score, _wrong);
      return;
    }
    setState(() {
      _index++;
      _selected = null;
      _loadOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[_index];
    final total = widget.questions.length;
    final answered = _selected != null;
    final isLast = _index == total - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category.emoji} ${widget.category.name}'),
        actions: [
          TextButton(onPressed: widget.onQuit, child: const Text('Quit')),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Question ${_index + 1} of $total',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('Score: $_score',
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF6C4DF6))),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_index + 1) / total,
                minHeight: 10,
                backgroundColor: const Color(0xFFE0DAF5),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C4DFF), Color(0xFF9B6BFF)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                q.text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: _options
                      .map((o) => OptionButton(
                            label: o,
                            answered: answered,
                            isCorrect: q.isCorrect(o),
                            isSelected: o == _selected,
                            onTap: () => _choose(o),
                          ))
                      .toList(),
                ),
              ),
            ),
            // Conditional rendering: the Next button appears after answering.
            if (answered)
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(isLast ? 'See Results' : 'Next Question'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
