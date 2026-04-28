class SubmitQuizTojson {
  final int quizId;
  final List<QuizAnswer> answers;

  SubmitQuizTojson({required this.quizId, required this.answers});

  Map<String, dynamic> toJson() {
    return {
      'quiz_id': quizId,
      'answers': answers.map((answer) => answer.toJson()).toList(),
    };
  }
}

class QuizAnswer {
  final int questionId;
  final int? questionOptionId;
  final String? answer;

  QuizAnswer({required this.questionId, this.questionOptionId, this.answer});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {'question_id': questionId};

    if (questionOptionId != null) {
      json['question_option_id'] = questionOptionId;
    }

    if (answer != null) {
      json['answer'] = answer;
    }

    return json;
  }
}
