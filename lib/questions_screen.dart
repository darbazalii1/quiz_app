import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/question.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectedAnswer});
  final void Function(String answer) onSelectedAnswer;
  @override
  State<QuestionsScreen> createState() {
    return _QuestionScreen();
  }
}

class _QuestionScreen extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  void switchQuestion(String selectedAnswer) {
    widget.onSelectedAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex = currentQuestionIndex + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                currentQuestion.text,
                style: GoogleFonts.playfairDisplay(
                  color: const Color.fromARGB(255, 255, 203, 254),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.left,
              ),
              const SizedBox(
                height: 30,
              ),
              ...currentQuestion.getShufflesAnswer().map((answer) {
                return AnswerButton(
                    answerText: answer,
                    onTap: () {
                      switchQuestion(answer);
                    });
              }),
              // AnswerButton(
              //   onTap: () {},
              //   answerText: currentQuetion.answer[0],
              // ),
              // AnswerButton(
              //   onTap: () {},
              //   answerText: currentQuetion.answer[1],
              // ),
              // AnswerButton(
              //   onTap: () {},
              //   answerText: currentQuetion.answer[2],
              // ),
              // AnswerButton(
              //   onTap: () {},
              //   answerText: currentQuetion.answer[3],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
