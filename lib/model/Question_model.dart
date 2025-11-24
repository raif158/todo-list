class QuestionModel {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswer;
  const QuestionModel({
    required this.id,
    required this.correctAnswer,
    required this.options,
    required this.question,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> data, String id) {
    return QuestionModel(
      id: id,
      correctAnswer: data['correctAnswer'],
      options: data['option'],
      question: data['question'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'correctAnswer': correctAnswer,
      'options': options,
    };
  }
}
