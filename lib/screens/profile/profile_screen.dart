import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../services/storage_service.dart';



class ProfileScreen extends StatefulWidget {

  const ProfileScreen({
    super.key,
  });


  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();

}





class _ProfileScreenState
    extends State<ProfileScreen> {


  final FirebaseAuth auth =
      FirebaseAuth.instance;


  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;



  final StorageService storage =
  StorageService();



  File? imageFile;


  bool loading = false;




  Future<void> pickImage() async {


    final picker =
    ImagePicker();



    final image =
    await picker.pickImage(

      source:
      ImageSource.gallery,

      imageQuality:
      80,

    );



    if(image == null) return;



    if(!mounted) return;



    setState(() {

      imageFile =
          File(image.path);

    });



  }







  Future<void> uploadImage() async {


    final user =
        auth.currentUser;



    if(user == null ||
        imageFile == null){

      return;

    }



    setState(() {

      loading = true;

    });



    try {



      final url =
      await storage.uploadProfileImage(

        imageFile!,

        user.uid,

      );



      if(url != null){


        await firestore

            .collection("users")

            .doc(user.uid)

            .update({

          "photoUrl":
          url,

        });


      }





    }catch(e){


      if(!mounted) return;



      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content:
          Text(
              e.toString()
          ),

        ),

      );


    }





    if(!mounted) return;



    setState(() {

      loading = false;

    });



  }







  Future<void> logout() async {


    await auth.signOut();



    if(!mounted) return;



    Navigator.pushNamedAndRemoveUntil(

      context,

      "/login",

          (route)=>false,

    );


  }








  @override
  Widget build(BuildContext context) {


    final user =
        auth.currentUser;



    if(user == null){


      return const Scaffold(

        body:
        Center(

          child:
          Text(
            "User tidak ditemukan",
          ),

        ),

      );


    }






    return Scaffold(



      appBar:
      AppBar(

        title:
        const Text(
            "Profile"
        ),


      ),







      body:

      StreamBuilder<DocumentSnapshot>(



        stream:

        firestore

            .collection("users")

            .doc(user.uid)

            .snapshots(),




        builder:
            (context,snapshot){



          if(snapshot.connectionState ==
              ConnectionState.waiting){


            return const Center(

              child:
              CircularProgressIndicator(),

            );


          }






          if(!snapshot.hasData ||
              !snapshot.data!.exists){


            return const Center(

              child:
              Text(
                "Data profile belum tersedia",
              ),

            );


          }






          final data =

          snapshot.data!.data()

          as Map<String,dynamic>;






          final String? photoUrl =

          data["photoUrl"]
              ?.toString();








          ImageProvider? profileImage;



          if(imageFile != null){


            profileImage =
                FileImage(

                    imageFile!

                );


          }

          else if(
          photoUrl != null &&
              photoUrl.isNotEmpty

          ){


            profileImage =
                NetworkImage(

                    photoUrl

                );


          }










          return SingleChildScrollView(



            padding:
            const EdgeInsets.all(20),




            child:

            Column(



              children: [






                CircleAvatar(


                  radius:
                  65,



                  backgroundImage:
                  profileImage,



                  child:

                  profileImage == null

                      ?

                  const Icon(

                    Icons.person,

                    size:
                    60,

                  )

                      :

                  null,


                ),






                const SizedBox(
                  height:20,
                ),







                Text(


                  data["nama"] ??
                      data["name"] ??
                      "User",



                  style:

                  const TextStyle(

                    fontSize:
                    22,


                    fontWeight:
                    FontWeight.bold,

                  ),


                ),





                const SizedBox(
                  height:5,
                ),





                Text(

                  data["email"] ??
                      user.email ??
                      "",


                  style:

                  const TextStyle(

                    color:
                    Colors.grey,

                  ),


                ),








                const SizedBox(
                  height:30,
                ),








                SizedBox(

                  width:
                  double.infinity,


                  child:

                  FilledButton.icon(

                    onPressed:
                    pickImage,


                    icon:
                    const Icon(
                        Icons.image
                    ),



                    label:
                    const Text(
                      "Pilih Foto",
                    ),


                  ),


                ),









                const SizedBox(
                  height:15,
                ),







                SizedBox(

                  width:
                  double.infinity,


                  child:

                  FilledButton(


                    onPressed:

                    loading

                        ?

                    null

                        :

                    uploadImage,



                    child:

                    loading

                        ?

                    const SizedBox(

                      width:
                      20,

                      height:
                      20,


                      child:
                      CircularProgressIndicator(

                        strokeWidth:
                        2,

                      ),

                    )

                        :

                    const Text(
                      "Upload Foto",
                    ),



                  ),


                ),








                const SizedBox(
                  height:30,
                ),







                SizedBox(

                  width:
                  double.infinity,


                  child:

                  FilledButton.icon(



                    style:

                    FilledButton.styleFrom(

                      backgroundColor:
                      Colors.red,

                    ),



                    onPressed:
                    logout,



                    icon:

                    const Icon(
                      Icons.logout,
                    ),



                    label:

                    const Text(
                      "Logout",
                    ),



                  ),


                )





              ],


            ),


          );



        },



      ),



    );



  }



}