import 'package:flutter/material.dart';
import '../../model/quiz.dart';
import '../widgets/app_button.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({
    super.key,
    required this.question,
    required this.questionIndex,
    required this.totalQuestions,
    required this.selectedIndex,
    required this.onSelect,
    required this.onNext,
  });

  final Question question;
  final int questionIndex;
  final int totalQuestions;
  final int? selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final isLast = questionIndex == totalQuestions - 1;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Question ${questionIndex + 1} of $totalQuestions",
              style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
          Text(question.text, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 20),

          ...List.generate(question.choices.length, (i) {
            return Card(
              child: RadioListTile<int>(
                title: Text(question.choices[i]),
                value: i,
                groupValue: selectedIndex,
                onChanged: (value) => onSelect(value!),
              ),
            );
          }),

          const SizedBox(height: 20),
          AppButton(
            label: isLast ? 'Finish' : 'Next',
            onTap: selectedIndex == null ? () {} : onNext,
          )
        ],
      ),
    );
  }
}
