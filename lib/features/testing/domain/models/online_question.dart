class OnlineQuestion {
  final String category;
  final String difficulty;
  final String question;
  final List<String> answers;
  final String correctAnswer;

  const OnlineQuestion({
    required this.category,
    required this.difficulty,
    required this.question,
    required this.answers,
    required this.correctAnswer,
  });
}
