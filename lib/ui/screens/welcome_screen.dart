import 'package:flutter/material.dart';
import '../widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.title,
    required this.questionCount,
    required this.onStart,
  });

  final String title;
  final int questionCount;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontSize: 28)),
          Text('$questionCount questions'),
          const SizedBox(height: 20),
          AppButton(label: 'Start Quiz', onTap: onStart),
        ],
      ),
    );
  }
}
