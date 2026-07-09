import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget{

  const NotificationScreen({super.key});


  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar:AppBar(

        title:
        const Row(

          children:[

            Icon(Icons.notifications),

            SizedBox(width:8),

            Text("Notifikasi"),

          ],

        ),

      ),


      body:

      const Center(

        child:

        Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[

            Icon(

              Icons.notifications_none,

              size:80,

              color:Colors.grey,

            ),


            SizedBox(height:15),


            Text(

              "Belum ada notifikasi",

              style:
              TextStyle(

                fontSize:18,

              ),

            ),


          ],

        ),

      ),

    );

  }

}