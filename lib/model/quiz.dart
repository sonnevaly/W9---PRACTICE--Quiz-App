class Question {
  final String text;
  final List<String> choices;
  final int correctIndex;

  Question({
    required this.text,
    required this.choices,
    required this.correctIndex,
  });
}

class Quiz {
  final String title;
  final List<Question> questions;

  Quiz({
    required this.title,
    required this.questions,
  });

  int get length => questions.length;
}

class PlayerSubmission {
  final List<int?> selectedAnswers;

  PlayerSubmission(int questionCount)
      : selectedAnswers = List<int?>.filled(questionCount, null);

  int calculateScore(Quiz quiz) {
    int score = 0;
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] == quiz.questions[i].correctIndex) {
        score++;
      }
    }
    return score;
  }
}
