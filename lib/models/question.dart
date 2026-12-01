/// Data model for one quiz question.
class Question {
  final String text;
  final List<String> options;
  final String answer; // the correct option text

  // Positional + named arguments mixed on purpose.
  const Question(this.text, this.options, {required this.answer});

  bool isCorrect(String choice) => choice == answer;
}

/// Data model for a quiz category.
class Category {
  final String name;
  final String emoji;
  final String description;
  final List<Question> questions;

  const Category({
    required this.name,
    required this.emoji,
    required this.description,
    required this.questions,
  });
}
