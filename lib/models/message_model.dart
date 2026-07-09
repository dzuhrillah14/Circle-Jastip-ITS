import 'package:cloud_firestore/cloud_firestore.dart';



class MessageModel {


  final String id;

  final String senderId;

  final String senderName;

  final String text;

  final DateTime createdAt;





  MessageModel({


    required this.id,


    required this.senderId,


    required this.senderName,


    required this.text,


    required this.createdAt,


  });








  factory MessageModel.fromMap(

      String id,

      Map<String,dynamic> data,

      ){


    return MessageModel(


      id:

      id,



      senderId:

      data["senderId"] ?? "",



      senderName:

      data["senderName"] ?? "User",



      text:

      data["text"] ?? "",




      createdAt:


      data["createdAt"] is Timestamp


          ?


      (data["createdAt"] as Timestamp)

          .toDate()



          :


      DateTime.now(),



    );


  }








  Map<String,dynamic> toMap(){



    return {



      "senderId":

      senderId,



      "senderName":

      senderName,



      "text":

      text,



      "createdAt":

      Timestamp.fromDate(

        createdAt,

      ),



    };


  }





}