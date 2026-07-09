import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';



class AuthService {


  final FirebaseAuth auth =
      FirebaseAuth.instance;


  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;





  Future<UserCredential> register({

    required String email,

    required String password,

    required String name,

    required String role,

  }) async {



    try {



      final credential =

      await auth.createUserWithEmailAndPassword(


        email: email.trim(),


        password: password.trim(),


      );





      final user = credential.user;




      if(user == null){

        throw Exception(
          "User gagal dibuat",
        );

      }






      await firestore

          .collection("users")

          .doc(user.uid)

          .set(



        UserModel(



          id: user.uid,


          name: name.trim(),


          email: email.trim(),


          role: role,


          isOnline: true,


          imageUrl: "",



        ).toMap(),



      );





      return credential;




    } on FirebaseAuthException catch(e){



      throw Exception(

        e.message ??

            "Registrasi gagal",

      );



    }



  }









  Future<UserCredential> login(

      String email,

      String password,

      ) async {



    try {



      final credential =

      await auth.signInWithEmailAndPassword(



        email: email.trim(),



        password: password.trim(),



      );




      return credential;



    } on FirebaseAuthException catch(e){



      switch(e.code){



        case "invalid-email":

          throw Exception(
            "Format email tidak valid",
          );



        case "user-not-found":

          throw Exception(
            "Email belum terdaftar",
          );



        case "wrong-password":

          throw Exception(
            "Password salah",
          );



        case "invalid-credential":

          throw Exception(
            "Email atau password salah",
          );



        default:

          throw Exception(

            e.message ??

                "Login gagal",

          );



      }



    }



  }









  Future<UserModel?> getUser(

      String uid,

      ) async {



    final snapshot =

    await firestore

        .collection("users")

        .doc(uid)

        .get();





    if(!snapshot.exists){

      return null;

    }





    return UserModel.fromMap(

      snapshot.id,

      snapshot.data()!,

    );



  }









  Future<String?> getUserRole(

      String uid,

      ) async {



    final snapshot =

    await firestore

        .collection("users")

        .doc(uid)

        .get();






    if(!snapshot.exists){

      return null;

    }





    return snapshot.data()?["role"];



  }









  Future<void> setOnline(

      String uid,

      bool status,

      ) async {



    await firestore

        .collection("users")

        .doc(uid)

        .update({


      "isOnline": status,


    });



  }








  Future<void> logout() async {


    await auth.signOut();


  }






  User? get currentUser => auth.currentUser;



}