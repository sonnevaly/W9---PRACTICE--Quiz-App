import 'package:flutter/material.dart';
import 'data/quiz_data.dart';
import '../ui/quiz_app.dart';

void main() {
  runApp(QuizApp(quiz: loadQuiz()));
}
