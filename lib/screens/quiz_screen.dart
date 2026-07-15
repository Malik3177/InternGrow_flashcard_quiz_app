import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models.dart';
import '../data/questions.dart';
import 'result_screen.dart';



class QuizScreen extends StatefulWidget {

  final String category;

  const QuizScreen({

    super.key,
    required this.category,

  });


  @override
  State<QuizScreen> createState()=>_QuizScreenState();

}




class _QuizScreenState extends State<QuizScreen>{


  late List<Question> questions;


  int currentQuestion = 0;

  int score = 0;


  String? selectedAnswer;


  bool answered = false;


  int timeLeft = 15;


  Timer? timer;



  @override
  void initState(){

    super.initState();


    questions = List.from(
        quizData[widget.category]!
    );


    questions.shuffle(
        Random()
    );


    startTimer();


  }




  void startTimer(){


    timer?.cancel();


    timeLeft = 15;


    timer = Timer.periodic(

      const Duration(seconds:1),

          (timer){


        if(timeLeft > 0){


          setState((){

            timeLeft--;

          });


        }

        else{


          timer.cancel();


          nextQuestion();


        }


      },


    );


  }





  void checkAnswer(String answer){


    if(answered) return;


    timer?.cancel();


    setState((){


      selectedAnswer = answer;

      answered = true;


      if(answer == questions[currentQuestion].answer){

        score++;

      }


    });


  }





  void nextQuestion(){


    if(currentQuestion < questions.length-1){


      setState((){


        currentQuestion++;

        selectedAnswer=null;

        answered=false;


      });


      startTimer();


    }

    else{


      timer?.cancel();


      saveHighScore();


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder:(context)=>ResultScreen(

            score:score,

            total:questions.length,

          ),

        ),

      );


    }


  }






  Future<void> saveHighScore() async{


    final prefs = await SharedPreferences.getInstance();


    int oldScore = prefs.getInt("highScore") ?? 0;


    if(score > oldScore){

      prefs.setInt(
        "highScore",
        score,
      );

    }


  }






  @override
  void dispose(){

    timer?.cancel();

    super.dispose();

  }







  @override
  Widget build(BuildContext context){


    final question = questions[currentQuestion];


    double progress =
        (currentQuestion + 1) / questions.length;



    return Scaffold(


      appBar: AppBar(

        title: Text(widget.category),

        centerTitle:true,

      ),




      body: Padding(

        padding:const EdgeInsets.all(20),


        child:Column(

          children:[


            Row(

              mainAxisAlignment:MainAxisAlignment.spaceBetween,


              children:[


                Text(

                  "Q ${currentQuestion+1}/${questions.length}",

                  style:const TextStyle(

                    fontWeight:FontWeight.bold,

                  ),

                ),



                Text(

                  "⏳ $timeLeft",

                  style:const TextStyle(

                    fontSize:18,

                    fontWeight:FontWeight.bold,

                  ),

                ),


              ],

            ),



            const SizedBox(height:15),



            LinearProgressIndicator(

              value:progress,

              minHeight:10,

            ),



            const SizedBox(height:30),



            Text(

              question.question,

              style:const TextStyle(

                fontSize:24,

                fontWeight:FontWeight.bold,

              ),

            ),



            const SizedBox(height:30),



            ...question.options.map((option){


              Color? color;



              if(answered){


                if(option == question.answer){

                  color = Colors.green;

                }

                else if(option == selectedAnswer){

                  color = Colors.red;

                }

              }



              return SizedBox(

                width:double.infinity,

                child:Container(

                  margin:const EdgeInsets.only(bottom:10),


                  child:ElevatedButton(


                    style:ElevatedButton.styleFrom(

                      backgroundColor:color,

                    ),


                    onPressed:(){

                      checkAnswer(option);

                    },


                    child:Text(option),

                  ),

                ),

              );


            }),



            const Spacer(),



            ElevatedButton(

              onPressed: answered ? nextQuestion : null,

              child:const Text("Next"),

            )


          ],

        ),

      ),

    );


  }


}