import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';



class StorageService{


  final FirebaseStorage storage =
      FirebaseStorage.instance;





  Future<String?> uploadBroadcastImage(

      File image,

      String uid,

      )async{


    try{



      final fileName =
          "broadcast_${DateTime.now().millisecondsSinceEpoch}.jpg";



      final ref =
      storage
          .ref()
          .child("broadcasts")
          .child(uid)
          .child(fileName);





      final uploadTask =
      await ref.putFile(

        image,

      );



      final url =
      await uploadTask.ref.getDownloadURL();



      return url;



    }catch(e){


      return null;


    }



  }





  Future<String?> uploadProfileImage(

      File image,

      String uid,

      )async{


    try{


      final fileName =
          "profile_${DateTime.now().millisecondsSinceEpoch}.jpg";



      final ref =
      storage
          .ref()
          .child("profiles")
          .child(uid)
          .child(fileName);





      final uploadTask =
      await ref.putFile(

        image,

      );



      final url =
      await uploadTask.ref.getDownloadURL();



      return url;



    }catch(e){


      return null;


    }


  }






  Future<void>deleteImage(

      String url,

      )async{


    try{


      await storage
          .refFromURL(url)
          .delete();



    }catch(_){}



  }



}