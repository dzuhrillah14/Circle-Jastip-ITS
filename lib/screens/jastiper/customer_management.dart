import 'package:flutter/material.dart';


class CustomerManagement extends StatelessWidget{

  const CustomerManagement({super.key});


  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar:AppBar(
        title:
        const Text(
          "Customer Online",
        ),
      ),


      body:
      const Center(

        child:Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[

            Icon(
              Icons.people_outline,
              size:70,
            ),

            SizedBox(height:15),

            Text(
              "Belum ada customer online",
            ),

          ],

        ),

      ),

    );

  }

}