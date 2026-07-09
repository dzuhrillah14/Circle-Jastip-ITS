import 'package:cloud_firestore/cloud_firestore.dart';

class PrivateChatModel{
  final String id;
  final String roomId;
  final String senderId;
  final String senderName;
  final String message;
  final DateTime createdAt;

  PrivateChatModel({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.senderName,
    required this.message,
    required this.createdAt,
  });

  factory PrivateChatModel.fromMap(
      String id,
      Map<String,dynamic> data,
      ){
    return PrivateChatModel(
      id:id,
      roomId:data["roomId"]??"",
      senderId:data["senderId"]??"",
      senderName:data["senderName"]??"",
      message:data["message"]??"",
      createdAt:data["createdAt"] is Timestamp
          ?(data["createdAt"] as Timestamp).toDate()
          :DateTime.now(),
    );
  }

  Map<String,dynamic> toMap(){
    return {
      "roomId":roomId,
      "senderId":senderId,
      "senderName":senderName,
      "message":message,
      "createdAt":Timestamp.fromDate(createdAt),
    };
  }
}