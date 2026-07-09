import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class CustomerProfile extends StatelessWidget{

  const CustomerProfile({super.key});


  @override
  Widget build(BuildContext context){


    final user=
        FirebaseAuth.instance.currentUser;



    return Scaffold(

      appBar:

      AppBar(

        title:
        const Text(
          "Profil Customer",
        ),

      ),


      body:

      Center(

        child:

        Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[


            const CircleAvatar(

              radius:45,

              child:

              Icon(

                Icons.person,

                size:50,

              ),

            ),


            const SizedBox(height:20),



            Text(

              user?.email ??
                  "Customer",

              style:

              const TextStyle(

                fontSize:18,

                fontWeight:
                FontWeight.bold,

              ),

            ),


          ],

        ),

      ),

    );


  }

}