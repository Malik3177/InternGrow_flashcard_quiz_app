import 'package:flutter/material.dart';
import 'quiz_screen.dart';



class ResultScreen extends StatelessWidget {


  final int score;

  final int total;



  const ResultScreen({

    super.key,

    required this.score,

    required this.total,

  });



  String getGrade(){


    double percentage = (score / total) * 100;


    if(percentage >= 80){

      return "Excellent 🎉";

    }

    else if(percentage >= 60){

      return "Good 👍";

    }

    else{

      return "Try Again 💪";

    }


  }



  @override
  Widget build(BuildContext context) {


    double percentage = (score / total) * 100;



    return Scaffold(


      appBar: AppBar(

        title: const Text(

          "Quiz Result",

        ),

        centerTitle:true,

      ),



      body: Center(


        child: Column(


          mainAxisAlignment: MainAxisAlignment.center,


          children:[



            const Icon(

              Icons.emoji_events,

              size:90,

              color:Colors.orange,

            ),



            const SizedBox(height:20),



            Text(

              "Your Score",

              style:TextStyle(

                fontSize:24,

                fontWeight:FontWeight.bold,

              ),

            ),



            const SizedBox(height:10),



            Text(

              "$score / $total",

              style:const TextStyle(

                fontSize:40,

                fontWeight:FontWeight.bold,

              ),

            ),



            const SizedBox(height:10),



            Text(

              "${percentage.toStringAsFixed(0)}%",

              style:const TextStyle(

                fontSize:30,

              ),

            ),



            const SizedBox(height:20),



            Text(

              getGrade(),

              style:const TextStyle(

                fontSize:25,

                fontWeight:FontWeight.bold,

              ),

            ),




            const SizedBox(height:40),



            ElevatedButton(


              onPressed:(){


                Navigator.pop(context);


              },


              child:const Text(

                "Back To Home",

              ),

            )



          ],


        ),


      ),


    );


  }


}