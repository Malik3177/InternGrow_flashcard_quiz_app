import 'package:flutter/material.dart';
import '../models.dart';
import 'quiz_screen.dart';



class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});



  final List<QuizCategory> categories = const [

    QuizCategory(
      title: "Flutter",
      description: "Learn Flutter & Widgets",
      image: "flutter",
    ),


    QuizCategory(
      title: "Dart",
      description: "Learn Dart Programming",
      image: "dart",
    ),


    QuizCategory(
      title: "Java",
      description: "Learn Java Basics",
      image: "java",
    ),

  ];




  IconData getIcon(String name){

    switch(name){

      case "flutter":
        return Icons.phone_android;


      case "dart":
        return Icons.code;


      case "java":
        return Icons.coffee;


      default:
        return Icons.book;

    }

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(

      body: Container(

        decoration: BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Colors.blue.shade100,

              Colors.white,

            ],

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

          ),

        ),



        child: SafeArea(


          child: Padding(

            padding: const EdgeInsets.all(20),


            child: Column(


              crossAxisAlignment: CrossAxisAlignment.start,



              children: [


                const Text(

                  "Flashcard Quiz",

                  style: TextStyle(

                    fontSize:32,

                    fontWeight:FontWeight.bold,

                  ),

                ),



                const SizedBox(height:5),



                const Text(

                  "Choose your learning category",

                  style:TextStyle(

                    fontSize:18,

                  ),

                ),




                const SizedBox(height:30),




                Expanded(

                  child: ListView.builder(


                    itemCount: categories.length,


                    itemBuilder:(context,index){



                      final category = categories[index];



                      return Card(


                        elevation:8,


                        margin:const EdgeInsets.only(bottom:20),




                        shape:RoundedRectangleBorder(


                          borderRadius:BorderRadius.circular(20),


                        ),




                        child: InkWell(



                          borderRadius:BorderRadius.circular(20),




                          onTap:(){



                            Navigator.push(



                              context,



                              MaterialPageRoute(



                                builder:(context)=>QuizScreen(

                                  category:category.title,

                                ),


                              ),


                            );


                          },





                          child:Padding(



                            padding:const EdgeInsets.all(20),




                            child:Row(



                              children:[



                                Container(



                                  padding:const EdgeInsets.all(15),



                                  decoration:BoxDecoration(



                                    color:Colors.blue.shade100,

                                    borderRadius:BorderRadius.circular(15),



                                  ),




                                  child:Icon(


                                    getIcon(category.image),


                                    size:40,


                                  ),



                                ),





                                const SizedBox(width:20),






                                Expanded(



                                  child:Column(



                                    crossAxisAlignment:CrossAxisAlignment.start,



                                    children:[



                                      Text(



                                        category.title,



                                        style:const TextStyle(



                                          fontSize:24,


                                          fontWeight:FontWeight.bold,



                                        ),



                                      ),




                                      const SizedBox(height:5),




                                      Text(


                                        category.description,


                                        style:const TextStyle(

                                          fontSize:16,

                                        ),


                                      ),



                                    ],


                                  ),



                                ),






                                const Icon(


                                  Icons.arrow_forward_ios,


                                )




                              ],



                            ),



                          ),




                        ),




                      );




                    },



                  ),



                )




              ],



            ),



          ),


        ),


      ),


    );


  }


}