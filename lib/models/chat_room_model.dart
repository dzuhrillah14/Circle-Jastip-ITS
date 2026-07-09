import 'package:cloud_firestore/cloud_firestore.dart';


class ChatRoomModel {


  final String id;

  final String customerId;

  final String customerName;

  final String jastiperId;

  final String jastiperName;

  final String broadcastId;

  final DateTime createdAt;



  ChatRoomModel({

    required this.id,

    required this.customerId,

    required this.customerName,

    required this.jastiperId,

    required this.jastiperName,

    required this.broadcastId,

    required this.createdAt,

  });






  Map<String,dynamic> toMap(){


    return {


      "customerId":
      customerId,


      "customerName":
      customerName,


      "jastiperId":
      jastiperId,


      "jastiperName":
      jastiperName,


      "broadcastId":
      broadcastId,


      "createdAt":
      Timestamp.fromDate(
        createdAt,
      ),



    };


  }







  factory ChatRoomModel.fromMap(

      String id,

      Map<String,dynamic> data,

      ){


    return ChatRoomModel(


      id:id,


      customerId:

      data["customerId"] ?? "",



      customerName:

      data["customerName"] ?? "",




      jastiperId:

      data["jastiperId"] ?? "",




      jastiperName:

      data["jastiperName"] ?? "",




      broadcastId:

      data["broadcastId"] ?? "",




      createdAt:

      data["createdAt"] is Timestamp

          ?

      (data["createdAt"] as Timestamp)
          .toDate()

          :

      DateTime.now(),



    );


  }



}