import '../model/quiz.dart';

Quiz loadQuiz() {
  return Quiz(
    title: 'General Knowledge Quiz',
    questions: [
      Question(
        text: 'What is the capital of France?',
        choices: ['London', 'Paris', 'Berlin', 'Tokyo'],
        correctIndex: 1,
      ),
      Question(
        text: 'Which language is used by Flutter?',
        choices: ['Java', 'Kotlin', 'Dart', 'Swift'],
        correctIndex: 2,
      ),
      Question(
        text: 'Who is the GOAT in football?',
        choices: ['Messi', 'Ronaldo', 'Zidane', 'Vathanaka'],
        correctIndex: 3,
      ),
    ],
  );
}
