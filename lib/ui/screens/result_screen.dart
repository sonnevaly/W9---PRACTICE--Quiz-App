import 'package:flutter/material.dart';
import '../../model/quiz.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.quiz,
    required this.submission,
    required this.score,
    required this.onRestart,
  });

  final Quiz quiz;
  final PlayerSubmission submission;
  final int score;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Your score: $score / ${quiz.length}",
              style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: quiz.length,
              itemBuilder: (context, index) {
                final q = quiz.questions[index];
                final selected = submission.selectedAnswers[index];
                final correct = q.correctIndex;

                return Card(
                  child: ListTile(
                    title: Text(q.text),
                    subtitle: Text(
                      "Your answer: ${selected == null ? "None" : q.choices[selected]}\n"
                      "Correct answer: ${q.choices[correct]}",
                    ),
                  ),
                );
              },
            ),
          ),

          ElevatedButton(
            onPressed: onRestart,
            child: const Text("Restart"),
          )
        ],
      ),
    );
  }
}
