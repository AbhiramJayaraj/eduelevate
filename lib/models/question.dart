

class Question {
  late final String id;
  late final String question;
  late final List<String> options;
  late final int correctIndex;

  // ignore: non_constant_identifier_names
  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}