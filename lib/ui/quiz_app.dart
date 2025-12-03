import 'package:flutter/material.dart';
import '../model/quiz.dart';
import '../ui/screens/welcome_screen.dart';
import '../ui/screens/question_screen.dart';
import '../ui/screens/result_screen.dart';

enum AppScreen { welcome, question, result }

class QuizApp extends StatefulWidget {
  const QuizApp({super.key, required this.quiz});

  final Quiz quiz;

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  AppScreen currentScreen = AppScreen.welcome;
  int currentQuestionIndex = 0;
  late PlayerSubmission submission;

  @override
  void initState() {
    super.initState();
    submission = PlayerSubmission(widget.quiz.length);
  }

  void startQuiz() {
    setState(() {
      currentScreen = AppScreen.question;
      currentQuestionIndex = 0;
    });
  }

  void selectAnswer(int index) {
    setState(() {
      submission.selectedAnswers[currentQuestionIndex] = index;
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < widget.quiz.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      setState(() {
        currentScreen = AppScreen.result;
      });
    }
  }

  void restart() {
    setState(() {
      submission = PlayerSubmission(widget.quiz.length);
      currentQuestionIndex = 0;
      currentScreen = AppScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (currentScreen) {
      case AppScreen.welcome:
        screen = WelcomeScreen(
          title: widget.quiz.title,
          questionCount: widget.quiz.length,
          onStart: startQuiz,
        );
        break;

      case AppScreen.question:
        screen = QuestionScreen(
          question: widget.quiz.questions[currentQuestionIndex],
          questionIndex: currentQuestionIndex,
          totalQuestions: widget.quiz.length,
          selectedIndex:
              submission.selectedAnswers[currentQuestionIndex],
          onSelect: selectAnswer,
          onNext: nextQuestion,
        );
        break;

      case AppScreen.result:
        screen = ResultScreen(
          quiz: widget.quiz,
          submission: submission,
          score: submission.calculateScore(widget.quiz),
          onRestart: restart,
        );
        break;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Quiz App')),
        body: screen,
      ),
    );
  }
}
