import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/private_chat_model.dart';

class PrivateChatService{

  final FirebaseFirestore firestore=
      FirebaseFirestore.instance;

  Stream<List<PrivateChatModel>> getMessages(
      String roomId,
      ){

    return firestore
        .collection("privateChats")
        .doc(roomId)
        .collection("messages")
        .orderBy(
      "createdAt",
      descending:false,
    )
        .snapshots()
        .map((snapshot){

      return snapshot.docs.map((doc){

        return PrivateChatModel.fromMap(
          doc.id,
          doc.data(),
        );

      }).toList();

    });
  }


  Future<void> sendMessage(
      PrivateChatModel message,
      )async{

    await firestore
        .collection("privateChats")
        .doc(message.roomId)
        .collection("messages")
        .add(
      message.toMap(),
    );

  }
}