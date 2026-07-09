import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/chat_model.dart';





class ChatService {



  final FirebaseFirestore firestore =

      FirebaseFirestore.instance;






  Future<void> sendMessage(

      ChatModel chat,

      ) async {



    await firestore

        .collection("messages")

        .add(


      chat.toMap(),


    );



  }








  Stream<List<ChatModel>> getMessages(


      String roomId,


      ){



    return firestore

        .collection("messages")

        .where(


      "roomId",


      isEqualTo:

      roomId,


    )

        .snapshots()

        .map((snapshot){





      final messages =



      snapshot.docs.map((doc){



        return ChatModel.fromMap(



          doc.id,



          doc.data(),



        );



      }).toList();







      messages.sort(



            (a,b)=>



            a.createdAt.compareTo(



              b.createdAt,



            ),



      );






      return messages;



    });



  }








  Stream<List<ChatModel>> getAllMessages(){



    return firestore

        .collection("messages")

        .snapshots()

        .map((snapshot){



      final messages =

      snapshot.docs.map((doc){



        return ChatModel.fromMap(



          doc.id,



          doc.data(),



        );



      }).toList();







      messages.sort(



            (a,b)=>



            a.createdAt.compareTo(



              b.createdAt,



            ),



      );






      return messages;



    });



  }




}