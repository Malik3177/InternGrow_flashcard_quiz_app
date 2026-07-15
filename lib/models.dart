class QuizCategory {


  final String title;
  final String description;
  final String image;


  const QuizCategory({

    required this.title,
    required this.description,
    required this.image,

  });


}



class Question {


  final String question;
  final List<String> options;
  final String answer;


  const Question({

    required this.question,
    required this.options,
    required this.answer,

  });


}