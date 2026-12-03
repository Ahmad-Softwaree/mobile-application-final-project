import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../theme.dart';
import '../widgets/answer_card.dart';

class PlayScreen extends StatefulWidget {
  final Category category;
  final List<Question> questions; // shuffled by the parent
  final void Function(List<Answer> picks) onFinished;
  final VoidCallback onQuit;

  const PlayScreen({
    super.key,
    required this.category,
    required this.questions,
    required this.onFinished,
    required this.onQuit,
  });

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  int _index = 0;
  Answer? _selected; // null = not answered yet
  final List<Answer> _picks = [];
  late List<Answer> _answers;

  @override
  void initState() {
    super.initState();
    _loadAnswers();
  }

  void _loadAnswers() {
    // Copy with spread, then shuffle so A/B change places every time.
    _answers = [...widget.questions[_index].answers]..shuffle();
  }

  void _choose(Answer answer) {
    setState(() {
      _selected = answer;
      _picks.add(answer);
    });
  }

  void _next() {
    if (_index == widget.questions.length - 1) {
      widget.onFinished(_picks);
      return;
    }
    setState(() {
      _index++;
      _selected = null;
      _loadAnswers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.questions.length;
    final answered = _selected != null;
    final isLast = _index == total - 1;

    return Scaffold(
      appBar: AppBar(
        // Shows which question number the user is on.
        title: Text('Question ${_index + 1} of $total'),
        actions: [
          TextButton(onPressed: widget.onQuit, child: const Text('Quit')),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_index + 1) / total,
                minHeight: 10,
                backgroundColor: AppColors.border,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '${widget.category.name} • ${widget.questions[_index].text}',
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.grey),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: AnswerCard(
                answer: _answers[0],
                color: AppColors.optionA,
                revealed: answered,
                isChosen: _selected?.id == _answers[0].id,
                onTap: () => _choose(_answers[0]),
              ),
            ),
            Container(
              width: 46,
              height: 46,
              margin: const EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.text,
                shape: BoxShape.circle,
              ),
              child: const Text('OR',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w900)),
            ),
            Expanded(
              child: AnswerCard(
                answer: _answers[1],
                color: AppColors.optionB,
                revealed: answered,
                isChosen: _selected?.id == _answers[1].id,
                onTap: () => _choose(_answers[1]),
              ),
            ),
            // Conditional rendering: Next button appears after answering.
            if (answered) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(isLast ? 'See Results' : 'Next Question'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
