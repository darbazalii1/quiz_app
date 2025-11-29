import 'package:flutter/material.dart';
import 'package:quiz_app/Result_screen.dart';
import 'package:quiz_app/data/question.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  // Widget? activeScreen;
  // @override
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();
  // }

  // void switchScreen() {
  //   setState(() {
  //     activeScreen = const QuestionsScreen();
  //   });
  // }
  // Ternary expression
  List<String> selectedAnswer = [];
  var activeScreen = 'startscreen';
  void switchScreen() {
    setState(() {
      activeScreen = 'questionscreen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswer.add(answer);
    if (selectedAnswer.length == questions.length) {
      setState(() {
        activeScreen = 'resultscreen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswer = [];
      activeScreen = 'questions_screen';
    });
  }

  @override
  Widget build(context) {
    // ternary expression
    // final screenWidget = activeScreen == 'startscreen'
    //     ? StartScreen(switchScreen)
    //     : const QuestionsScreen();
    // if statement
    Widget screenWidget = StartScreen(switchScreen);
    if (activeScreen == 'questionscreen') {
      screenWidget = QuestionsScreen(
        onSelectedAnswer: chooseAnswer,
      );
    }
    if (activeScreen == 'resultscreen') {
      screenWidget = ResultScreen(
        chosenAnswer: selectedAnswer,
        onRestart: restartQuiz,
      );
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.deepPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          // ternary expression
          // awa regae yakam ballam dawtane lanaw widgetaka hamue lanaw
          // yak variable dabey w variablaka lera bang bkaeawa
          // child: activeScreen == 'startscreen'
          //     ? StartScreen(switchScreen)
          //     : const QuestionsScreen(),
          child: screenWidget,
        ),
      ),
    );
  }
}
