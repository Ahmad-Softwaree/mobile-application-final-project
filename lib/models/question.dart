/// One option of a question, with the % of people who chose it.
class Answer {
  final int id;
  final String name;
  final int percentage;

  const Answer({
    required this.id,
    required this.name,
    required this.percentage,
  });
}

/// One "Would you rather" question with its two answers.
class Question {
  final int id;
  final int categoryId; // which category this question belongs to
  final String text;
  final List<Answer> answers;

  const Question({
    required this.id,
    required this.categoryId,
    required this.text,
    required this.answers,
  });
}
