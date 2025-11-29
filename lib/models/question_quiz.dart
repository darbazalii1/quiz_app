class QuizQuestion {
  const QuizQuestion(this.text, this.answer);
  final String text;
  final List<String> answer;
  List<String> getShufflesAnswer() {
    final shuffleList = List.of(answer); // copy to a new list answer
    shuffleList.shuffle();
    return shuffleList;
  }
}
