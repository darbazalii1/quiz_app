import 'package:flutter/material.dart';

class QuestinIdentifier extends StatelessWidget {
  const QuestinIdentifier(
      {super.key, required this.isCorrectanswer, required this.questionIndex});
  final int questionIndex;
  final bool isCorrectanswer;
  @override
  Widget build(BuildContext context) {
    final questionNumber = questionIndex + 1;
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrectanswer ? Colors.yellow : Colors.red,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        questionNumber.toString(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
